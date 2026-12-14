{
  lib,
  config,
  ...
}:
{
  users.users = lib.attrsets.genAttrs config._changeMe.users.users (name: {
    isNormalUser = true;
    # TODO: Although this will always get changed, it's probably worth
    # picking something secure and encrypting it with either sops or agenix
    # whenever I get to that
    initialPassword = "Passw0rd";
    extraGroups = [
      "wheel"
      "nix"
    ];
    home = "/home/${name}";
  });
}
