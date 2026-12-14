{
  lib,
  ...
}:
{
  options._changeMe.profiles.basic.enable = lib.options.mkEnableOption "Enables basic shell stuff";
  options._changeMe.profiles.workstation.enable =
    lib.options.mkEnableOption "A personal desktop computer";
}
