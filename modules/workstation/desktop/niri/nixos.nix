{ lib, config, ... }:
lib.mkIf config._changeMe.profiles.workstation.twm.enable {
  programs.niri.enable = true;
  systemd.user.services.niri.enableDefaultPath = false;
}
