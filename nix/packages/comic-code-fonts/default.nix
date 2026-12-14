{
  pkgs ? import <nixpkgs> { },
}:
pkgs.stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "comic-code-fonts";
  version = "1.0.0";

  src = pkgs.fetchzip {
    url = "https://adryd.co/i/packages/comic-code/comic-code.zip";
    hash = "sha256-YdjPbVNszqt0mUp8m3qlvasZQGejcfGaPbFsEguE2Cs=";
  };

  phases = [
    "unpackPhase"
    "installPhase"
  ];

  installPhase = ''
    	runHook preInstall
      
    	mkdir -p $out/share/fonts

    	install -Dm644 ./*.otf -t $out/share/fonts
    	runHook postInstall
  '';

  meta = with pkgs.lib; {
    description = "Comic Code";
    homepage = "https://tosche.net/fonts/comic-code";
    license = licenses.nonfree;
    platforms = platforms.all;
  };
})
