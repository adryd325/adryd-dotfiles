{ lib, config, ... }:
lib.mkIf config._changeMe.services.boot-splash.enable {
  boot.initrd.systemd.services.bootText = {
    description = "Boot Splash";
    serviceConfig.Type = "oneshot";
    wantedBy = [ "initrd.target" ];

    unitConfig = {
      DefaultDependencies = false;
    };

    script = lib.strings.fileContents ./boot.sh;
  };
}
