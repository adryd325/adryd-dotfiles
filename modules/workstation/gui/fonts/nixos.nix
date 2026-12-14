{
  pkgs,
  lib,
  config,
  self',
  ...
}:
lib.mkIf config._changeMe.profiles.workstation.enable {
  fonts.packages = with pkgs; [
    inter
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-monochrome-emoji
    terminus_font
    terminus_font_ttf
    unifont
    corefonts
    agave
    self'.packages.comic-code-fonts
    pretendard
    # TODO: Comic Code, Pretendard
  ];
}
