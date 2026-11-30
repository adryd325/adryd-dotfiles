{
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

  networking.networkmanager.enable = true;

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
