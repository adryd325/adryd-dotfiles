{
  self,
  lib,
  pkgs,
  config,
  ...
}:
{
  options._changeMe.hardware.no-yubikey-keyboard.enable =
    self.lib.options.mkEnableOptionWithDefault "no-yubikey-keyboard"
      (config._changeMe.profiles.workstation.enable && pkgs.stdenv.hostPlatform.isLinux);

  config.assertions = lib.modules.mkIf config._changeMe.hardware.no-yubikey-keyboard.enable [
    (self.lib.modules.assertIsLinux pkgs)
  ];
}
