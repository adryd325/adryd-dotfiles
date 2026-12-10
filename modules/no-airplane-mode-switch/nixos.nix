{
  lib,
  pkgs,
  config,
  ...
}:
lib.modules.mkIf config.settings.hardware.no-airplane-mode-switch.enable {
  services.udev.extraHwdb = lib.fileContents ./99-no-airplane-mode-switch.hwdb;
}
