{
  pkgs,
  lib,
  self,
  system,
  username,
  ...
}:
let
  mkEntry = (
    branch: discordName: {
      name = "Moonlight ${discordName}";
      exec = "${
        lib.getExe' self.packages.${system}.moonlight-launcher "moonlight-${branch}"
      } --local /home/${username}/_/moonlight/dist/injector.js %U";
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
{
  xdg.desktopEntries = {
    moonlight = mkEntry "stable" "Stable";
    moonlight-canary = mkEntry "canary" "Canary";
  };

  stylix.polarity = "light";
  stylix.enableReleaseChecks = false;

  stylix.targets.gtk.enable = true;
  stylix.targets.gnome.enable = true;
  stylix.targets.xresources.enable = true;
  stylix.targets.fcitx5.enable = true;
  stylix.targets.firefox.enable = true;
  # stylix.targets.nixos-icons.enable = true;
  # stylix.targets.fontconfig.enable = true;

}
