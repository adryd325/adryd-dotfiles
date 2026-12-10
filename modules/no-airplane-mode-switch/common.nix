{
  self,
  lib,
  pkgs,
  config,
  ...
}:
{
  options.settings.hardware.no-airplane-mode-switch.enable =
    lib.options.mkEnableOption "no-airplane-mode-switch";

  config.assertions = lib.modules.mkIf config.settings.hardware.no-airplane-mode-switch.enable [
    (self.lib.modules.assertIsLinux pkgs)
  ];
}
