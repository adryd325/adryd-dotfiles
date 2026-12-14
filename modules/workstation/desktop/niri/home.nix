{
  lib,
  osConfig,
  pkgs,
  ...
}:
lib.mkIf osConfig._changeMe.profiles.workstation.twm.enable {
  xdg.configFile."niri/config.kdl".source = ./niri.kdl;
}
