{
  lib,
  osConfig,
  ...
}:
lib.mkIf osConfig._changeMe.profiles.workstation.enable {
  programs.wezterm = {
    enable = true;
    enableBashIntegration = true;

    # settings = {
    #   font_size = 13;
    #   font = lib.generators.mkLuaInline ''wezterm.font("Comic Code")'';
    # };
  };
}
