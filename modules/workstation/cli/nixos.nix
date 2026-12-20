{
  lib,
  config,
  pkgs,
  ...
}:
lib.mkIf config._changeMe.profiles.workstation.enable {

  programs.nh = {
    enable = true;
    clean = {
      enable = true;
      extraArgs = "--keep 5 --keep-since 3d";
    };
    # flake = "${ar_dir}";
  };

  environment.systemPackages = with pkgs; [
    nixfmt

    htop

    shfmt

    nodejs
    pnpm

    # CLI
    git
    gh
    bat
    wl-clipboard
    mitmproxy
    dnsutils # dig command
    nmap
    gcc # readelf
    e2fsprogs # chattr/lsattr
    openssl
    chawan # browser, better than elinks
    ffmpeg
    yt-dlp
    gnupg
    mtr
    binwalk
    lsof
    unzip
    zip
    p7zip
    bzip2
    cdrtools
    imagemagick
    gifski
    inetutils
    dig
    nmap
    whois
    usbutils # lsusb
    pciutils # lspci
    screen
    jq
    espeak-ng
    aria2
    # TODO: https://github.com/adryd325/adryd-dotfiles/blob/v6/hosts/popsicle/package-list.sh
    # there's probably something to grab from here too https://github.com/adryd325/adryd-dotfiles/blob/2c3070da54d1bdaf93272473c86a4eca923b236b/install/macos/packages.sh
  ];
}
