{
  lib,
  config,
  pkgs,
  ...
}:
lib.mkIf config._changeMe.profiles.workstation.enable {
  # environment.systemPackages = with pkgs; [
  #   podman-compose
  # ];

  # virtualisation.podman = {
  #   enable = true;
  #   dockerCompat = true;
  #   defaultNetwork.settings.dns_enabled = true;
  # };

  # users.groups.podman.members = config._changeMe.users.users;
}
