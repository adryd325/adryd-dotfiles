{
  lib,
  config,
  pkgs,
  ...
}:
lib.mkIf config._changeMe.profiles.workstation.twm.enable {
  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
      pkgs.xdg-desktop-portal-gnome
    ];
    config = {
      common.default = [ "gnome" ];
    };
  };
}
