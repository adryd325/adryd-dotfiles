{
  description = "adryd-dotfiles";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.zst";
    nixpkgs-unstable.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";

    determinate.url = "https://flakehub.com/f/DeterminateSystems/determinate/*";

    home-manager = {
      type = "github";
      owner = "nix-community";
      repo = "home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    laminix = {
      type = "github";
      owner = "jackboykin";
      repo = "laminix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      type = "github";
      owner = "nix-community";
      repo = "stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    fenix = {
      type = "github";
      owner = "nix-community";
      repo = "fenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      ...
    }:
    let
      inherit (self.lib.systems) forAllSystems;
      inherit (self.lib.hosts) mkHosts;
    in
    {
      lib = import ./nix/lib {
        inherit inputs;
        inherit (nixpkgs) lib;
      };

      formatter = forAllSystems (pkgs: pkgs.nixfmt-tree);

      packages = forAllSystems (pkgs: import ./nix/packages { inherit pkgs inputs; });

      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = with pkgs; [
            git
            nano
            curl
            nh
            just
            sops
          ];
        };
      });

      nixosConfigurations = mkHosts [
        {
          id = "bd727b87";
          name = "framework-13";
          arch = "x86_64";
          class = "nixos";
        }
        {
          id = "68dc8474";
          name = "files";
          arch = "x86_64";
          class = "nixos";
        }
      ];
      darwinConfigurations = mkHosts [ ];
    };
}
