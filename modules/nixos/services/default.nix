{
  imports = [
    ./ssh.nix
    ./pipewire.nix
    ./borg.nix
    ./syncthing.nix
    ./nix-ld.nix
    ./usbmuxd.nix
  ];

  services = {
    # avahi required for service discovery
    avahi.enable = true;

    printing.enable = true;

    fprintd.enable = true;

    gpm.enable = true;

    flatpak.enable = true;

    tuned.enable = true;

    gvfs.enable = true;

    upower.enable = true;
  };
}
