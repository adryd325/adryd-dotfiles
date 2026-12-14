{
  lib,
  pkgs,
  config,
  ...
}:
lib.modules.mkIf config._changeMe.hardware.no-yubikey-keyboard.enable {
  services.udev.packages = [
    (pkgs.writeTextFile {
      name = "no-yubikey-keyboard";
      text = lib.fileContents ./99-no-yubikey-keyboard.rules;
      destination = "/etc/udev/rules.d/99-no-yubikey-keyboard.rules";
    })
  ];
}
