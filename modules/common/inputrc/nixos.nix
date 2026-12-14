{ lib, config, ... }:
lib.mkIf config._changeMe.profiles.basic.enable {
  environment.etc.inputrc.source = ./inputrc;
}
