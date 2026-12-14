{ lib, config, ... }:
lib.mkIf config._changeMe.profiles.workstation.enable {
  users.groups.dialout.members = config._changeMe.users.users;
}
