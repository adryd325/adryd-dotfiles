{ lib, config, ... }:
lib.mkIf config._changeMe.profiles.workstation.enable {
  networking.networkmanager.enable = true;
  users.groups.networkmanager.members = config._changeMe.users.users;

  services.resolved = {
    enable = true;
    settings.Resolve = {
      DNSSEC = "true";
      Domains = [ "~." ];
      DNSOverTLS = "opportunistic";
      FallbackDNS = [
        "8.8.8.8#dns.google"
        "8.8.4.4#dns.google"
      ];
    };
  };

  networking.nameservers = [
    "8.8.8.8"
    "8.8.4.4"
  ];
}
