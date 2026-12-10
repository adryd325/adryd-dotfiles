{
  lib,
  ...
}:
{
  options.profiles.desktop.enable = lib.options.mkEnableOption "profile for a personal-use workstation";
}
