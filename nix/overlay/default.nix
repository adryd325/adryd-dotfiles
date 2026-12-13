# This gets imported in lib/systems.nix
(final: prev: {
  xwayland-satellite = prev.xwayland-satellite.overrideAttrs (old: rec {
    patches = old.patches ++ [
      ./xwayland-satellite/490.patch
    ];
  });

  inkscape = prev.inkscape.overrideAttrs (old: rec {
    patches = old.patches ++ [
      ./inkscape/7996.patch
    ];
  });

  gpm = prev.gpm.overrideAttrs (old: rec {
    patches = old.patches ++ [
      ./gpm/0001-add-support-to-report-a-mouse-events-via-stdin-with-.patch
    ];
  });
})
