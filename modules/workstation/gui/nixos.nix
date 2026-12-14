{
  lib,
  config,
  pkgs,
  ...
}:
lib.mkIf config._changeMe.profiles.workstation.enable {
  programs.wireshark.enable = true;
  users.groups.wireshark.members = config._changeMe.users.users;

  programs._1password.enable = true;
  programs._1password-gui = {
    enable = true;
    polkitPolicyOwners = config._changeMe.users.users;
  };
}
