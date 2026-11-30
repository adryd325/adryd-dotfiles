{
  lib,
  fetchFromGitHub,
  makeWrapper,
  electron,
  stdenv,
  copyDesktopItems,
  fetchNpmDeps,
  makeDesktopItem,
  npmHooks,
  nodejs,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "moebius";
  version = "1.0.29";

  src = fetchFromGitHub {
    owner = "blocktronics";
    repo = "moebius";
    tag = "${finalAttrs.version}";
    hash = "sha256-yQH6JnoWCOEaqceJJmNwHuQ2dVzcQzNQkwO0Qd0kJZg=";
  };

  npmDeps = fetchNpmDeps {
    inherit (finalAttrs) pname version src;
    hash = "sha256-VKI28Pk7bQYfRwxv49ohWVzHJHS48ICxUqpec3cMpGU=";
  };

  nativeBuildInputs = [
    makeWrapper
    nodejs
    npmHooks.npmConfigHook
  ]
  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ copyDesktopItems ];

  env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;

  buildPhase = ''
    runHook preBuild

    npm install
    ./node_modules/.bin/electron-builder \
      --dir \
      -l \
      -c.electronDist=${electron.dist} \
      -c.electronVersion=${electron.version}

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p "$out/share/moebius"
    cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/share/moebius"

    runHook postInstall
  '';

  postFixup = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
    makeWrapper ${electron}/bin/electron $out/bin/moebius \
      --add-flags $out/share/moebius/resources/app.asar \
      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
      --set-default ELECTRON_IS_DEV 0 \
      --inherit-argv0
  '';

  desktopItems = [
    (makeDesktopItem {
      name = "com.github.blocktronics.moebius";
      exec = "moebius %u";
      desktopName = "moebius";
      startupWMClass = "com.github.blocktronics.moebius";
      categories = [
        "Network"
        "InstantMessaging"
      ];
    })
  ];

  meta = {
    description = "Modern ANSI & ASCII Art Editor";
    homepage = "https://github.com/blocktronics/moebius";
    license = lib.licenses.asl20;
    maintainers = [ ];
    mainProgram = "moebius";
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
    ];
  };
})
