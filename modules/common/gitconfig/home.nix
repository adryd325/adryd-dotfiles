{ lib, osConfig, ... }:
lib.mkIf osConfig._changeMe.profiles.basic.enable {
  home.file.".gitconfig".source = ./gitconfig;
  home.file.".gitignore".source = ./gitignore;
}
