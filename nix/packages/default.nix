{
  pkgs,
  inputs,
  ...
}:
removeAttrs (pkgs.lib.customisation.makeScope pkgs.newScope (self: {
  inherit inputs;

  moonlight-launcher = pkgs.callPackage ./moonlight-launcher {
    # fenix = inputs.fenix.packages."${system}";
  };

  ida-pro = pkgs.callPackage ./ida-pro { };

  binary-ninja = pkgs.callPackage ./binary-ninja { };

  moebius = pkgs.callPackage ./moebius { };

  xwayland-satellite = pkgs.xwayland-satellite.overrideAttrs (old: rec {
    patches = old.patches ++ [
      ./xwayland-satellite/490.patch
    ];
  });

  inkscape = pkgs.inkscape.overrideAttrs (old: rec {
    patches = old.patches ++ [
      ./inkscape/7996.patch
    ];
  });

})) [ "inputs" ]
