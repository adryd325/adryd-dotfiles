{
  lib,
  config,
  inputs,
  pkgs,
  self',
  ...
}:
lib.mkIf config._changeMe.profiles.workstation.enable {
  stylix = {
    enable = true;
    autoEnable = false;
    enableReleaseChecks = false;
    polarity = "dark";

    base16Scheme = {
      scheme = "Mellow - Edit";
      base00 = "#141212";
      base01 = "#1d1b1b";
      base02 = "#433e3e";
      base03 = "#5f5757";
      base04 = "#817575";
      base05 = "#c9c7cd";
      base06 = "#e3e2e5";
      base07 = "#ffffff";
      base08 = "#ea83a5";
      base09 = "#f5a091";
      base0A = "#e6b99d";
      base0B = "#90b99f";
      base0C = "#85b5ba";
      base0D = "#aca1cf";
      base0E = "#e29eca";
      base0F = "#a89898";
      base10 = "#2d2a2a";
      base11 = "#393535";
      base12 = "#f591b2";
      base13 = "#f0c5a9";
      base14 = "#9dc6ac";
      base15 = "#99c9ce";
      base16 = "#b9aeda";
      base17 = "#ecaad6";
    };

    fonts = {
      sizes = {
        applications = 13;
      };
      sansSerif = {
        package = pkgs.inter;
        name = "Inter Display";
      };
      serif = {
        package = pkgs.inter;
        name = "Inter Display";
      };
      monospace = {
        package = self'.packages.comic-code-fonts;
        name = "Comic Code";
      };
      emoji = {
        package = pkgs.noto-fonts-monochrome-emoji;
        name = "Noto Emoji";
      };
    };

    targets.console.enable = true;
    targets.fontconfig.enable = true;
    targets.gtk.enable = true;
  };
}
