{
  pkgs,
  lib,
  extraFiles ? "",
  hexPatches ? [ ],
  # hexPatches: hex patterns to substitute in specified files immediately after
  # install. Can be used, for example, to replace the embedded SSL certificates
  # for compatibility with a self-hosted Lumina server.
  # Since IDA Pro is distributed as a binary, such patching is the only recourse
  # available to us for interoperability purposes.
  ...
}:
let
  pythonForIDA = pkgs.python313.withPackages (ps: with ps; [ rpyc ]);
  patchScript = lib.concatMapStringsSep "\n" (
    p:
    let
      forcecntDecl = lib.optionalString (p ? assertCount) "my $forcecnt = ${toString p.assertCount};";
    in
    ''
      perl -0777 -pi -e '${forcecntDecl} my $cnt = (s/\Q''${\pack("H*","${p.from}")}\E/''${\pack("H*","${p.to}")}/g) || 0; die "Expected $forcecnt substitutions, did $cnt\n" if defined $forcecnt && $cnt != $forcecnt' "$IDADIR/${p.filename}"
    ''
  ) hexPatches;
in
pkgs.stdenv.mkDerivation rec {
  pname = "ida-pro";
  version = "9.4.260714";

  srcs = [
    (pkgs.fetchurl {
      url = "https://vaclive.party/software/ida-pro/releases/download/${version}/ida-pro_94_x64linux.run";
      sha256 = "sha256-6rtkw8hJ04WHWVWDWenOvPF+KpG8xgUjUz34uERiqlQ=";
    })
    (pkgs.fetchurl {
      url = "https://vaclive.party/software/ida-pro/releases/download/${version}/linux_patched.zip";
      sha256 = "sha256-HNtnAUC3i7DjaxtuOn+l+J8kB+MPG1QkT2CF7fCEjVU=";
    })
  ];

  desktopItem = pkgs.makeDesktopItem {
    name = "ida-pro";
    exec = "ida";
    icon = ./ida-pro.png;
    comment = meta.description;
    desktopName = "IDA Pro";
    genericName = "Interactive Disassembler";
    categories = [ "Development" ];
    startupWMClass = "IDA";
  };
  desktopItems = [ desktopItem ];

  nativeBuildInputs = with pkgs; [
    # temp
    (patchelf.overrideAttrs (
      finalAttrs: previousAttrs: {
        version = "0.15.2";
        src = fetchurl {
          url = "https://github.com/NixOS/patchelf/releases/download/${finalAttrs.version}/patchelf-${finalAttrs.version}.tar.bz2";
          hash = "sha256-F3RfVkFZyOIo/EEtplogSLhGxLa0Igt3y/IkFuAvLXw=";
        };
      }
    ))

    makeWrapper
    copyDesktopItems
    autoPatchelfHook
    qt6.wrapQtAppsHook
    p7zip
  ];

  # We just get a runfile in $src, so no need to unpack it.
  dontUnpack = true;

  # Add everything to the RPATH, in case IDA decides to dlopen things.
  runtimeDependencies = with pkgs; [
    cairo
    dbus
    fontconfig
    freetype
    glib
    gtk3
    libdrm
    libGL
    libkrb5
    libsecret
    qt6.qtwayland
    libunwind
    libxkbcommon
    libsecret
    openssl.out
    stdenv.cc.cc
    libice
    libsm
    libx11
    libxau
    libxcb
    libxext
    libxi
    libxrender
    libxcb-image
    libxcb-keysyms
    libxcb-render-util
    libxcb-wm
    zlib
    curl.out
    pythonForIDA
  ];
  buildInputs =
    runtimeDependencies
    ++ (with pkgs; [
      qt6.qtbase
    ]);

  dontWrapQtApps = true;
  autoPatchelfHookIgnoreMissingDeps = [
    "libQt6Core.so.6"
    "libQt6DBus.so.6"
    "libQt6Gui.so.6"
    "libQt6Network.so.6"
    "libQt6OpenGL.so.6"
    "libQt6OpenGLWidgets.so.6"
    "libQt6PrintSupport.so.6"
    "libQt6Svg.so.6"
    "libQt6WaylandClient.so.6"
    "libQt6WaylandEglClientHwIntegration.so.6"
    "libQt6WaylandEglCompositorHwIntegration.so.6"
    "libQt6Widgets.so.6"
    "libQt6XcbQpa.so.6"
    "libQt6Xml.so.6"
  ];

  installPhase = ''
    runHook preInstall

    function print_debug_info() {
      if [ -f installbuilder_installer.log ]; then
        cat installbuilder_installer.log
      else
        echo "No debug information available."
      fi
    }

    trap print_debug_info EXIT

    mkdir -p $out/bin $out/lib $out/opt/.local/share/applications

    # IDA depends on quite some things extracted by the runfile, so first extract everything
    # into $out/opt, then remove the unnecessary files and directories.
    IDADIR="$out/opt"
    # IDA doesn't always honor `--prefix`, so we need to hack and set $HOME here.
    HOME="$out/opt"

    IFS=' ' read -r installer patch <<< "$srcs"

    # Invoke the installer with the dynamic loader directly, avoiding the need
    # to copy it to fix permissions and patch the executable.
    $(cat $NIX_CC/nix-support/dynamic-linker) $installer \
      --mode unattended --debuglevel 4 --prefix $IDADIR

    ${patchScript}

    ls -la "$IDADIR"
    7z x -o"$IDADIR" -aoa "$patch"
    for f in $IDADIR/linux_patched/*; do
      chmod -x "$f"
      mv "$f" "$IDADIR"
    done
    rm -rf "$IDADIR/linux_patched"

    # Some libraries come with the installer.
    addAutoPatchelfSearchPath $IDADIR

    # Manually patch libraries that dlopen stuff.
    cp $IDADIR/libida.so $out/lib/
    patchelf --add-needed libpython3.13.so $out/lib/libida.so
    patchelf --add-needed libcrypto.so $out/lib/libida.so
    patchelf --add-needed libsecret-1.so.0 $out/lib/libida.so

    # Link the binaries to the output.
    # Also, hack the PATH so that pythonForIDA is used over the system python.
    for bb in ida; do
      wrapProgram $IDADIR/$bb \
        --prefix IDADIR : $IDADIR \
        --prefix QT_PLUGIN_PATH : $IDADIR/plugins/platforms \
        --prefix PYTHONPATH : $out/bin/idalib/python \
        --prefix PATH : ${pythonForIDA}/bin:$IDADIR \
        --prefix LD_LIBRARY_PATH : $out/lib
      ln -s $IDADIR/$bb $out/bin/$bb
    done

    if [ -n "${extraFiles}" ]
      then cp -r "${extraFiles}"/* $out/opt/
    fi

    runHook postInstall
  '';

  meta = with lib; {
    description = "The world's smartest and most feature-full disassembler";
    homepage = "https://hex-rays.com/ida-pro/";
    license = licenses.mit;
    mainProgram = "ida";
    maintainers = with maintainers; [ msanft ];
    platforms = [ "x86_64-linux" ]; # Right now, the installation script only supports Linux.
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
  };
}
