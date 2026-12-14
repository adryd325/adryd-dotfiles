{
  pkgs,
  lib,
  config,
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
    # TODO: Comic Code, Pretendard
  ];
}
