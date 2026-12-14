{
  lib,
  osConfig,
  pkgs,
  self',
  ...
}:
lib.mkIf osConfig._changeMe.profiles.workstation.enable {
  programs.firefox.enable = true;
}
