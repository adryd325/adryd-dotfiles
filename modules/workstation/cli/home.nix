{
  lib,
  osConfig,
  pkgs,
  ...
}:
lib.mkIf osConfig._changeMe.profiles.workstation.enable {

}
