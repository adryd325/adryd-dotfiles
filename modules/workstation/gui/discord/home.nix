{
  pkgs,
  lib,
  self',
  osConfig,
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
  home.packages = with pkgs; [
    self'.packages.moonlight-launcher
    discord
    discord-canary
  ];

  xdg.desktopEntries = {
    moonlight = mkEntry "stable" "Stable";
    moonlight-canary = mkEntry "canary" "Canary";
  };
}
