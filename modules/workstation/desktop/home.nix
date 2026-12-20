{
  lib,
  osConfig,
  pkgs,
  self,
  ...
}:
lib.mkIf osConfig._changeMe.profiles.workstation.twm.enable {
  home.packages = with pkgs; [
    xwayland-satellite
    brightnessctl
    swaybg
    onestepback
    adwaita-icon-theme
  ];

  services.wlsunset = {
    enable = true;
    sunrise = "07:00";
    sunset = "18:00"; # I'm bound to get pissed at this in the summer
    temperature.night = 3500;
  };

  programs.swaylock.enable = true; # Super+Alt+L in the default setting (screen locker)

  services.mako.enable = true; # notification daemon
  services.mako.extraConfig = ''
    [urgency=low]
    default-timeout=5000

    [urgency=normal]
    default-timeout=5000

    [urgency=critical]
    default-timeout=0
  '';

  services.swayidle.enable = true; # idle management daemon
  services.polkit-gnome.enable = true; # polkit

  services.wbg = {
    enable = true;
    extraArgs = [ "-s" ];
    # TODO: copy this into the nix store
    image = /home/adryd/.adryd/extra/wallpaper/2026/taylor-van-riper-yQorCngxzwI-unsplash.jpg;
  };
}
