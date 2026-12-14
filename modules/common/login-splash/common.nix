{ lib, ... }: {
  options._changeMe.services.login-splash.enable = lib.options.mkEnableOption "Enable login splash";
}
