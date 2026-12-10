{
  username,
  self,
  inputs,
  config,
  system,
  self',
  ...
}:
{
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "bak";
    extraSpecialArgs = {
      inherit
        inputs
        self'
        self
        ;

      system = system;
      host = config.networking.hostName;
      os_config = config;

      user = config.home-manager.users.${username};
      home = config.home-manager.users.${username}.home.homeDirectory;
    };

    users.${username} = {
      home.stateVersion = "26.05";
      imports = [
        ../../modules/home-manager/default.nix
      ];
    };
  };
}
