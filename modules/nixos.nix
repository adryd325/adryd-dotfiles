{
  config,
  self,
  self',
  inputs,
  inputs',
  unstablePkgs,
  lib,
  ...
}:
{
  imports = [
    inputs.home-manager.nixosModules.home-manager
  ];

  home-manager = {
    verbose = true;
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = {
      inherit
        self
        self'
        inputs
        inputs'
        unstablePkgs
        ;
    };

    users = lib.attrsets.genAttrs config._changeMe.users.users (name: {
      # imports = [ "${self}/homes/${name}" ];
    });

    sharedModules = self.lib.modules.listModulesRecursive "home.nix";
  };
}
