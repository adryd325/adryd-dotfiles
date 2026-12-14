{
  lib,
  config,
  pkgs,
  ...
}:
lib.mkIf config._changeMe.profiles.workstation.enable {

  systemd.oomd.enable = true;
  boot.kernel.sysctl."kernel.sysrq" = 1;

  # TODO: Move to nix/ subdir, or genericise out of this

  nix = {
    settings = {
      # flakes and nix command enabled in common
      keep-derivations = false;
      keep-outputs = false;

      substituters = [ ];
      trusted-public-keys = [ ];

      cores = 2; # dont kill my system when rebuilding
    };

    optimise = {
      automatic = true;
      dates = [ "03:00" ];
    };
  };

  # TODO: genericise out of this

  boot = {
    kernelPackages = pkgs.linuxPackages_latest;

    loader = {
      timeout = 5;
      efi = {
        canTouchEfiVariables = true;
      };
      systemd-boot = {
        enable = true;
      };
    };
  };
}
