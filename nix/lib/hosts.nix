{
  inputs,
  lib,
}:
let
  inherit (inputs) self nixpkgs;
  inherit (self.lib.modules) listModulesRecursive;
  inherit (self.lib.systems) pkgsFor;
  inherit (lib.attrsets) mapAttrs;

  mkHost = (
    {
      id ? null, # Should be set if system uses ZFS
      name,
      arch,
      class,
    }:
    let
      os =
        {
          nixos = "linux";
          darwin = "darwin";
        }
        .${class};
      system = "${arch}-${os}";

      inputs' = mapAttrs (_: mapAttrs (_: v: v.${system} or v)) inputs;
    in
    nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = {
        inherit self inputs inputs';

        self' = inputs'.self;
        username = "adryd"; # TODO: stop depending on this
        unstablePkgs = pkgsFor.${system};
      };
      modules = [
        {
          networking.hostName = name;
          nixpkgs.hostPlatform = system;
        }
        {
          nixpkgs.pkgs = pkgsFor.${system};
        }
        "${self}/hosts/${name}"
        # "${self}/modules/${class}.nix"
      ]
      ++ (lib.lists.optional (class == "nixos") { networking.hostId = id; })
      ++ listModulesRecursive "common.nix"
      ++ listModulesRecursive "${class}.nix";
    }
  );

  mkHosts =
    hosts:
    lib.attrsets.listToAttrs (
      map (host: {
        inherit (host) name;
        value = mkHost host;
      }) hosts
    );
in
{
  inherit mkHost mkHosts;
}
