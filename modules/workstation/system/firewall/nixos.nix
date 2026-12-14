{ lib, config, ... }:
lib.mkIf config._changeMe.profiles.workstation.enable {
  networking.firewall = {
    enable = true;
    allowedTCPPortRanges = [
      {
        from = 13337;
        to = 13340;
      }
    ];
    allowedUDPPortRanges = [
      {
        from = 13337;
        to = 13340;
      }
    ];
  };
}
