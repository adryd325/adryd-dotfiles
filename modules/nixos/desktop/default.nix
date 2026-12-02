{ pkgs, lib, ... }: {
  # TODO:
  # - calendar w/caldav
  # - weather
  # - todos
  # - performance mon
  # - volume and audio devices
  # - networkmanager vpn toggle
  # - networkmanager wired wireless toggle
  # - bt toggle and add device
  # - ppd toggles, or just keep it always in power save for laptop
  # - notifications, dnd
  # - screenshots
  # - desktop backgrounds
  # - lock screen with autolock
  # - blue light screen tint at night
  # - brightness keys that work

  services.greetd = {
    enable = true;
    restart = true;
    useTextGreeter = true;

    settings.default_session = {
      user = "greeter";
      command = lib.strings.concatStringsSep " " [
        (lib.meta.getExe pkgs.tuigreet)
        "--asterisks"
        "--time"
        "--title"
        "--custom-title $(hostname)"
        "--background doom"
      ];
    };
  };

  programs.niri.enable = true;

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

  systemd.user.services.niri.enableDefaultPath = false;

  security.polkit.enable = true; # polkit
  services.gnome.gnome-keyring.enable = true; # secret service
  security.pam.services.swaylock = { };

  programs.waybar.enable = true; # top bar
  environment.systemPackages = with pkgs; [
    alacritty
    fuzzel
    swaylock
    mako
    swayidle
    swaybg
    xwayland-satellite # xwayland support
  ];

  xdg.portal.config.niri = {
    "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ]; # or "kde"
  };

}
