{
  self,
  lib,
  pkgs,
  config,
  ...
}:
{
  options._changeMe.hardware.no-airplane-mode-switch.enable =
    lib.options.mkEnableOption "no-airplane-mode-switch";

  config.assertions = lib.modules.mkIf config._changeMe.hardware.no-airplane-mode-switch.enable [
    (self.lib.modules.assertIsLinux pkgs)
  ];
}
