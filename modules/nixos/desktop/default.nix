{ pkgs, lib, ... }: {
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # services.greetd = {
  #   enable = true;
  #   settings = {
  #     default_session = {
  #       user = "greeter";
  #       command = lib.getExe' pkgs.tuigreet "tuigreet"; # you may pass `--config` here
  #     };
  #   };
  # };

  # programs.niri.enable = true;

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

  # systemd.user.services.niri.enableDefaultPath = false;

  # security.polkit.enable = true; # polkit
  # services.gnome.gnome-keyring.enable = true; # secret service
  # security.pam.services.swaylock = { };

  # programs.waybar.enable = true; # top bar
  # environment.systemPackages = with pkgs; [
  #   alacritty
  #   fuzzel
  #   swaylock
  #   mako
  #   swayidle
  #   swaybg
  #   xwayland-satellite # xwayland support
  # ];

  # xdg.portal.config.niri = {
  #   "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ]; # or "kde"
  # };

}
