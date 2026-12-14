{ lib, config, ... }:
lib.mkIf config._changeMe.profiles.workstation.enable {
  services.pipewire = {
    enable = true;

    alsa.enable = true;
    pulse.enable = true;
    wireplumber.enable = true;

    # opens UDP ports 6001-6002
    raopOpenFirewall = true;

    extraConfig.pipewire = {
      "10-airplay" = {
        "context.modules" = [
          {
            name = "libpipewire-module-raop-discover";

            # increase the buffer size if you get dropouts/glitches
            # args = {
            #   "raop.latency.ms" = 500;
            # };
          }
        ];
      };
    };
  };

  # rtkit allows Pipewire to use the realtime scheduler for increased performance.
  security.rtkit.enable = true;
}
