{
  pkgs,
  lib,
  config,
  ...
}:
lib.mkIf config._changeMe.profiles.workstation.enable {
  programs.nix-ld = {
    enable = true;
    # TODO: Decide on a list of packages
    # libraries = with pkgs; [
    #   glib
    #   nspr
    # ];
  };
}
