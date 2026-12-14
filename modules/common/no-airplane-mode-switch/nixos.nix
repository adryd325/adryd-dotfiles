{
  lib,
  pkgs,
  config,
  ...
}:
lib.modules.mkIf config._changeMe.hardware.no-airplane-mode-switch.enable {
  services.udev.extraHwdb = lib.fileContents ./99-no-airplane-mode-switch.hwdb;
}
