{
  lib,
  options,
  ...
}:
{
  options._changeMe.profiles.workstation.gnome.enable = lib.options.mkEnableOption "Gnome";
  options._changeMe.profiles.workstation.twm.enable =
    lib.options.mkEnableOption "Niri and its decorations";
}
