{
  pkgs,
  lib,
  config,
  ...
}:
lib.mkIf config._changeMe.profiles.workstation.enable {
  services.usbmuxd = {
    enable = true;
    package = pkgs.usbmuxd2;
  };

  environment.systemPackages = with pkgs; [
    libimobiledevice
  ];
}
