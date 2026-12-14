{
  pkgs,
  lib,
  config,
  ...
}:
lib.mkIf config._changeMe.profiles.workstation.enable {
  programs.appimage = {
    enable = true;
    binfmt = true;
  };
}
