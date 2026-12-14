{
  lib,
  config,
  ...
}:
lib.mkIf config._changeMe.profiles.workstation.enable {
  services = {
    # avahi required for service discovery
    avahi.enable = true;

    printing.enable = true;

    fprintd.enable = true;

    gpm.enable = true;

    flatpak.enable = true;

    tuned.enable = true;

    gvfs.enable = true;

    upower.enable = true;
  };
}
