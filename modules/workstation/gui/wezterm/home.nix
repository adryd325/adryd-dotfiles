{
  lib,
  osConfig,
  ...
}:
lib.mkIf osConfig._changeMe.profiles.workstation.enable {
  programs.wezterm = {
    enable = true;
    enableBashIntegration = true;
    extraConfig = (builtins.readFile ./wezterm.lua);

    colorSchemes = {
      mellow-edit = {
        background = "#141212";
        foreground = "#c9c7cd";

        cursor_fg = "#171616";
        cursor_bg = "#e3e2e5";
        cursor_border = "#e3e2e5";

        selection_fg = "#e3e2e5";
        selection_bg = "#3c3b3e";

        scrollbar_thumb = "#5f5757";
        split = "#5f5757";

        ansi = [
          "#2a2727"
          "#ea83a5"
          "#90b99f"
          "#e6b99d"
          "#aca1cf"
          "#e29eca"
          "#85b5ba"
          "#d4c0c0"
        ];
        brights = [
          "#393535"
          "#f591b2"
          "#9dc6ac"
          "#f0c5a9"
          "#b9aeda"
          "#ecaad6"
          "#99c9ce"
          "#ddcaca"
        ];

        tab_bar = {
          background = "#141212";
          active_tab = {
            bg_color = "#171616";
            fg_color = "#c9c7cd";
          };
          inactive_tab = {
            bg_color = "#1a1818";
            fg_color = "#5f5757";
          };
          inactive_tab_hover = {
            bg_color = "#1a1818";
            fg_color = "#c9c7cd";
          };
          new_tab = {
            bg_color = "#141212";
            fg_color = "#5f5757";
          };
          new_tab_hover = {
            bg_color = "#141212";
            fg_color = "#c9c7cd";
          };
        };
      };
    };
  };
}
