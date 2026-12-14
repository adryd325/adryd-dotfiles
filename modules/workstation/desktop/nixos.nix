{
  lib,
  config,
  pkgs,
  ...
}:
lib.mkIf config._changeMe.profiles.workstation.twm.enable {
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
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

}
