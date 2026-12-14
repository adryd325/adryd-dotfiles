{ lib, config, ... }:
lib.mkIf config._changeMe.profiles.workstation.enable {
  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
      AllowUsers = config._changeMe.users.users;
      MaxAuthTries = 4;
      PerSourcePenalties = "crash:3600s authfail:3600s max:86400s";
    };
  };
}
