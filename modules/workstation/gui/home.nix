{
  lib,
  osConfig,
  pkgs,
  self',
  ...
}:
lib.mkIf osConfig._changeMe.profiles.workstation.enable {
  home.packages = with pkgs; [

    # social
    telegram-desktop
    signal-desktop
    teams-for-linux

    parsec-bin
    virt-viewer
    vscode
    obsidian
    qbittorrent
    tor-browser

    kdePackages.dolphin
    kdePackages.kio
    kdePackages.kio-fuse
    kdePackages.kio-extras
    kdePackages.qtsvg
    kdePackages.kcharselect
    kdePackages.ark
    wireshark # needed for gui alongside programs.wireshark.enable
    nautilus
    mpv

    prismlauncher

    networkmanagerapplet
    pavucontrol

    helvum
    libreoffice

    chromium
    gnomeExtensions.system-monitor

    self'.packages.ida-pro
    self'.packages.binary-ninja

    # Go and support the maker of aseprite https://aseprite.org/. Although
    # you can just build it yourself, I suggest buying a copy to support it's
    # development
    aseprite
    inkscape
    gimp
  ];

  xdg.desktopEntries = {
    signal = {
      name = "Signal";
      exec = "signal-desktop --password-store=gnome-libsecret %U";
      terminal = false;
      categories = [
        "Network"
        "InstantMessaging"
      ];
      icon = "signal-desktop";
    };
  };

}
