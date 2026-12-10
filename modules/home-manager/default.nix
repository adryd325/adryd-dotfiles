{
  pkgs,
  lib,
  self',
  username,
  inputs,
  ...
}:
let
  #   mkEntry = (
  #     branch: discordName: {
  #       name = "Moonlight ${discordName}";
  #       exec = "${lib.getExe' self'.legacyPackages.moonlight-launcher "moonlight-${branch}"} --local /home/adryd/_/moonlight/dist/injector.js %U";
  #       icon = "discord";
  #       comment = "Moonlight for Discord ${discordName}";
  #       categories = [
  #         "Network"
  #         "InstantMessaging"
  #       ];
  #       settings = {
  #         StartupWMClass = "moonlight-${lib.toLower discordName}";
  #       };
  #     }
  #   );
in
{
  stylix = {
    enable = true;
    autoEnable = false;

    targets = {
      alacritty = {
        enable = true;
      };
      firefox = {
        enable = true;
        profileNames = [ "default" ];
      };
      fuzzel.enable = true;
    };
  };

  home.packages = with pkgs; [
    fuzzel
    swayidle
    wbg
    adwaita-icon-theme
    adwaita-icon-theme-legacy
    quickshell
  ];

  programs.firefox = {
    enable = true;

    profiles = {
      default = {
        # bookmarks, extensions, search engines...
      };
    };
  };

  programs.alacritty.enable = true;

  # xdg.desktopEntries = {
  #   moonlight = mkEntry "stable" "Stable";
  #   moonlight-canary = mkEntry "canary" "Canary";
  # };

  xdg.configFile."niri/config.kdl".source = ./niri.kdl;
  xdg.configFile."waybar/config.jsonc".source = ./waybar.jsonc;
  xdg.configFile."waybar/style.css".source = ./waybar.css;
  xdg.configFile."networkmanager-dmenu/config.ini".source = ./networkmanager-dmenu.ini;
}
