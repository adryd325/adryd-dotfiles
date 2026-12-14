{
  lib,
  config,
  ...
}:
let
  inherit (lib.options) mkOption;
  inherit (lib.types) enum listOf str;
  cfg = config._changeMe.users;
in
{
  options._changeMe.users = {
    users = mkOption {
      type = listOf str;
      description = "All users that will use this system.";
    };

    primaryUser = mkOption {
      type = enum cfg.users;
      description = "The primary user that will use this system.";
      default = lib.lists.head cfg.users;
    };
  };
}
