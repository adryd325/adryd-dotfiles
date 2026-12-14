{ lib, osConfig, ... }:
lib.mkIf osConfig._changeMe.profiles.workstation.enable {
  stylix = {
    enable = true;
    autoEnable = false;

    targets = {
      wezterm.enable = true;
      mako.enable = true;
      rofi = {
        enable = false;
        fonts.enable = false;
      };
    };
  };
}
