{ lib, ... }: {
  options._changeMe.services.boot-splash.enable = lib.options.mkEnableOption "Enables boot splash";
}
