{
  pkgs,
  lib,
  osConfig,
  ...
}:
lib.mkIf osConfig._changeMe.profiles.workstation.enable {
  home.packages = with pkgs; [
    vscode
  ];
}
