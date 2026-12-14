{
  pkgs,
  inputs,
  ...
}:
removeAttrs (pkgs.lib.customisation.makeScope pkgs.newScope (self: {
  inherit inputs;

  moonlight-launcher = pkgs.callPackage ./moonlight-launcher {
    fenix = inputs.fenix.packages."${pkgs.stdenv.hostPlatform.system}";
  };

  ida-pro = pkgs.callPackage ./ida-pro { };

  binary-ninja = pkgs.callPackage ./binary-ninja { };

  moebius = pkgs.callPackage ./moebius { };

  comic-code-fonts = pkgs.callPackage ./comic-code-fonts { };

})) [ "inputs" ]
