{ lib, config, ... }:
lib.mkIf config._changeMe.profiles.basic.enable {
  programs.bash = {
    enable = true;
    interactiveShellInit = builtins.readFile ./bashrc.sh;
  };
}
