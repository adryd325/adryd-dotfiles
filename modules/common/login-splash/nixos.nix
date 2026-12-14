{ lib, config, ... }:
lib.mkIf config._changeMe.services.login-splash.enable {
  environment.etc."issue".source = ./issue.ans;
  # Hide hostname in getty so that hostname in issue isnt redundant
  services.getty.extraArgs = [ "--nohostname" ];
}
