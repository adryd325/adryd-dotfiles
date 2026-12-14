{
  pkgs,
  lib,
  self',
  osConfig,
  inputs',
  unstablePkgs,
  ...
}:
let
  mkEntry = (
    branch: discordName: {
      name = "Moonlight ${discordName}";
      exec = "${lib.getExe' self'.packages.moonlight-launcher "moonlight-${branch}"} --local /home/adryd/_/moonlight/dist/injector.js %U";
      icon = "discord";
      comment = "Moonlight for Discord ${discordName}";
      categories = [
        "Network"
        "InstantMessaging"
      ];
      settings = {
        StartupWMClass = "moonlight-${lib.toLower discordName}";
      };
    }
  );
in
lib.mkIf osConfig._changeMe.profiles.workstation.enable {
  home.packages = [
    self'.packages.moonlight-launcher
    unstablePkgs.discord
    unstablePkgs.discord-canary
    # Temp until phoenix hits stable
    pkgs.steam-run-free
  ];

  xdg.desktopEntries = {
    moonlight = mkEntry "stable" "Stable";
    moonlight-canary = mkEntry "canary" "Canary";
    discord-development = {
      name = "Discord Development";
      exec = "${lib.getExe pkgs.steam-run-free} /home/adryd/discord-phoenix/bin/discord-phoenix";
      terminal = false;
      categories = [
        "Network"
        "InstantMessaging"
      ];
      icon = "discord";
    };
  };
}
