{
  inputs,
  lib,
}:
let
  inherit (inputs) nixpkgs nixpkgs-unstable self;
  inherit (nixpkgs) lib;

  systems = [
    "x86_64-linux"
    "aarch64-linux"
    "aarch64-darwin"
  ];

  # one nixpkgs per system, shared by every host and every output below, so
  # nothing gets evaluated on a second instance
  pkgsFor = lib.attrsets.genAttrs systems (
    system:
    import nixpkgs {
      inherit system;
      config = import ../nixpkgs.nix;
      overlays = [
        (import ../overlay)
      ];
    }
  );

  unstablePkgsFor = lib.attrsets.genAttrs systems (
    system:
    import nixpkgs-unstable {
      inherit system;
      config = import ../nixpkgs.nix;
      overlays = [
        # (import ../overlay)
      ];
    }
  );

  forAllSystems = fn: lib.attrsets.mapAttrs (_: fn) pkgsFor;
in
{
  inherit
    systems
    forAllSystems
    pkgsFor
    unstablePkgsFor
    ;
}
