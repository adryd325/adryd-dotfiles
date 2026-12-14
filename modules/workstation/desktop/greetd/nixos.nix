{
  lib,
  config,
  pkgs,
  ...
}:
lib.mkIf config._changeMe.profiles.workstation.twm.enable {
  services.greetd = {
    enable = true;
    restart = true;
    useTextGreeter = true;

    settings.default_session = {
      user = "greeter";
      command = lib.strings.concatStringsSep " " [
        (lib.meta.getExe pkgs.tuigreet)
        "--asterisks"
        "--time"
        "--title"
        "--custom-title $(hostname)"
        "--background doom"
      ];
    };
  };
}
