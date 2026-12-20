{
  lib,
  osConfig,
  pkgs,
  ...
}:
lib.mkIf osConfig._changeMe.profiles.workstation.twm.enable {
  # Stolen from halley :)
  programs.rofi = {
    enable = true;
    settings = {
      cycle = true;
      font = "Comic Code 16"; # NOTE: mildly cursed way of setting font family and size at the same time
      terminal = "wezterm";
      modes = [
        "combi"
        "calc"
        "emoji"
        "window"
      ];
      combi-modes = [
        "drun"
        "run"
      ];
      # calc.display-name = "calc: ";
      # drun.display-name = "drun: ";
      # emoji.display-name = "emoji: ";
      # file-browser-extended.display-name = "file browser: ";
    };
    plugins = with pkgs; [
      rofi-file-browser
      rofi-calc
      rofi-emoji
    ];
  };

  # NOTE: rofi-power-menu doesn't ship as a rofi plugin, so we have to do this
  home.packages = with pkgs; [
    rofi-power-menu
  ];
}
