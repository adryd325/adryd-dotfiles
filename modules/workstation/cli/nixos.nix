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
  ];
}
