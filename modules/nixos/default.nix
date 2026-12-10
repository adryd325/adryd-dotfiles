{
  system,
  self,
  self',
  inputs,
  pkgs,
  username,
  modulesPath,
  lib,
  ...
}:
{
  imports = [
    "${modulesPath}/installer/scan/not-detected.nix"
    inputs.home-manager.nixosModules.home-manager
    inputs.stylix.nixosModules.stylix
    inputs.laminix.nixosModules.default
    ./services
    ./gnome
    ./home-manager.nix
    ./glitter
    ./networking.nix
    ./stylix
    ../../modules/localhost-dev
    ../../modules/bashrc/nixos.nix
    ../../modules/inputrc/nixos.nix
  ];

  time.timeZone = "America/Toronto";
  i18n.defaultLocale = "en_CA.UTF-8";

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
  };

  profiles.desktop.enable = true;
  environment.laminix.enable = true;

  boot = {
    kernelPackages = pkgs.linuxPackages_latest;

    loader = {
      timeout = 5;
      efi = {
        canTouchEfiVariables = true;
      };
      systemd-boot = {
        enable = true;
      };
    };
  };

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    nixfmt
    discord
    discord-canary
    parsec-bin
    telegram-desktop
    signal-desktop
    virt-viewer
    vscode
    htop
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
    pavucontrol
    wireshark # needed for gui alongside programs.wireshark.enable
    helvum
    libreoffice
    shfmt
    gimp
    chromium
    gnomeExtensions.system-monitor
    self'.legacyPackages.inkscape
    #self'.moonlight-launcher
    self'.legacyPackages.ida-pro
    self'.legacyPackages.binary-ninja
    alacritty
    nodejs
    pnpm
    aseprite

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

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    NIXPKGS_ALLOW_UNFREE = "1";
    XDG_SESSION_TYPE = "wayland";
    SDL_VIDEODRIVER = "wayland";
    SDL_VIDEO_DRIVER = "wayland";
    CLUTTER_BACKEND = "wayland";
    GDK_BACKEND = "wayland";
    WLR_BACKEND = "vulkan";
    # For as long as xwayland-satellite patch 490 is enabled, this should be double the cursor size in niri.kdl
    # XCURSOR_SIZE = "48";
    # XCURSOR_THEME = "Adwaita";
  };

  programs._1password.enable = true;
  programs._1password-gui = {
    enable = true;
    polkitPolicyOwners = [ "${username}" ];
  };

  systemd.oomd.enable = true;
  boot.kernel.sysctl."kernel.sysrq" = 1;

  virtualisation.docker = {
    enable = true;
  };

  programs.wireshark.enable = true;

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  users.users.${username} = {
    isNormalUser = true;
    description = username;
    initialPassword = "Passw0rd";
    extraGroups = [
      "wireshark"
      "wheel"
      "networkmanager"
      "dialout"
      "docker"
    ];
  };

  nix = {
    settings = {
      # flakes and nix command enabled in common
      keep-derivations = false;
      keep-outputs = false;

      substituters = [ ];
      trusted-public-keys = [ ];

      cores = 2; # dont kill my system when rebuilding
    };

    optimise = {
      automatic = true;
      dates = [ "03:00" ];
    };
  };

  programs.nh = {
    enable = true;
    clean = {
      enable = true;
      extraArgs = "--keep 5 --keep-since 3d";
    };
    # flake = "${ar_dir}";
  };

  fonts.packages = with pkgs; [
    inter
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-monochrome-emoji
    terminus_font
    terminus_font_ttf
    unifont
    corefonts
  ];

  environment.extraInit = ''
    export XDG_DATA_DIRS="$XDG_DATA_DIRS:${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
  '';

}
