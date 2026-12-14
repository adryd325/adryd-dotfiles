{
  pkgs,
  lib,
  config,
  ...
}:
lib.mkIf config._changeMe.profiles.workstation.gnome.enable {
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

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

  # I don't remember why this was needed. I think it was to get KDE apps to behave.
  # I'll leave it off for now until I find whatever I needed this for
  # environment.extraInit = ''
  #   export XDG_DATA_DIRS="$XDG_DATA_DIRS:${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
  # '';
}
