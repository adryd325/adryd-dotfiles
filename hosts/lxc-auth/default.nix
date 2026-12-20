{
  modulesPath,
  ...
}:
{
  system.stateVersion = "26.05";
  networking.hostName = "lxc-auth";

  imports = [
    (modulesPath + "/virtualisation/proxmox-lxc.nix")
    ./services/authentik.nix
  ];

  networking.firewall = {
    enable = true;
    allowPing = true;
  };
}
