{
  self,
  lib,
  pkgs,
  config,
  ...
}:
{
  options.settings.hardware.no-yubikey-keyboard.enable =
    self.lib.options.mkEnableOptionWithDefault "no-yubikey-keyboard"
      (config.profiles.desktop.enable && pkgs.stdenv.hostPlatform.isLinux);

  config.assertions = lib.modules.mkIf config.settings.hardware.no-yubikey-keyboard.enable [
    (self.lib.modules.assertIsLinux pkgs)
  ];
}
