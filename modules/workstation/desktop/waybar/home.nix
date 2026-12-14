{
  lib,
  osConfig,
  pkgs,
  ...
}:
lib.mkIf osConfig._changeMe.profiles.workstation.twm.enable {
  programs.waybar.enable = true;
  programs.waybar.systemd.enable = true;

  xdg.configFile."waybar/config.jsonc".source = ./waybar.jsonc;
  xdg.configFile."waybar/style.css".source = ./waybar.css;
}
