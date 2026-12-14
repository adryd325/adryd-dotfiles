{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}:

{
  system.stateVersion = "26.05";
  networking.hostName = "framework-13";

  imports = [
    "${modulesPath}/installer/scan/not-detected.nix"
    ./localhost-dev
    ./borg.nix
    ./syncthing.nix
  ];

  _changeMe = {
    services.boot-splash.enable = true;
    services.login-splash.enable = true;

    users.users = [ "adryd" ];
    users.primaryUser = "adryd";
    # services.whatever.enable = true;

    profiles.basic.enable = true;
    profiles.workstation = {
      enable = true;
      gnome.enable = true;
    };
  };

  environment.sessionVariables = {
    NIXPKGS_ALLOW_UNFREE = "1";
  };

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

  services.fwupd.enable = true;

  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

  hardware.bluetooth.enable = true;

  boot = {
    loader.systemd-boot.extraEntries = {
      "fedoragrub.conf" = ''
        title Fedora Grub
        efi /EFI/fedora/grubx64.efi
      '';
    };

    initrd = {
      availableKernelModules = [
        "nvme"
        "xhci_pci"
        "thunderbolt"
        "usbhid"
        "usb_storage"
        "sd_mod"
      ];
      kernelModules = [ ];
      luks.devices."luks--fcaa015b-b33e-44cd-ad40-3380632eb3b9".device =
        "/dev/disk/by-uuid/fcaa015b-b33e-44cd-ad40-3380632eb3b9";
    };
    kernel.sysctl = {
      "vm.swappiness" = 5;
    };
    kernelParams = [ "amdgpu.abmlevel=0" ];
    kernelModules = [ "kvm-amd" ];
    extraModulePackages = [ ];
  };

  swapDevices = [
    {
      device = "/swap/swapfile";
      size = 2 * 1024;
    }
  ];

  fileSystems = {
    "/" = {
      device = "/dev/mapper/luks--fcaa015b-b33e-44cd-ad40-3380632eb3b9";
      fsType = "btrfs";
      options = [ "subvol=nixos-root,compress=zstd,ssd,noatime,discard" ];
    };

    "/home" = {
      device = "/dev/mapper/luks--fcaa015b-b33e-44cd-ad40-3380632eb3b9";
      fsType = "btrfs";
      options = [ "subvol=home,compress=zstd,ssd,noatime,discard" ];
    };

    "/swap" = {
      device = "/dev/mapper/luks--fcaa015b-b33e-44cd-ad40-3380632eb3b9";
      fsType = "btrfs";
      options = [ "subvol=swap,noatime,discard" ];
    };

    "/boot" = {
      device = "/dev/disk/by-uuid/C4BA-9A96";
      fsType = "vfat";
      options = [
        "fmask=0022"
        "dmask=0022"
      ];
    };
  };
}
