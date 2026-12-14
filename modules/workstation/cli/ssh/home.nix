{
  pkgs,
  lib,
  osConfig,
  ...
}:
lib.mkIf osConfig._changeMe.profiles.workstation.enable {
  home.file.".ssh/config".text =
    let
      op-agent =
        if pkgs.stdenv.hostPlatform.isDarwin then
          "~/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"
        else
          "~/.1password/agent.sock";
      op-agent-snippet =
        if osConfig.programs._1password.enable then
          ''
            Host *
              IdentityAgent ${op-agent}
          ''
        else
          "";
    in
    ''
      ${op-agent-snippet}

      ${lib.fileContents ./config}
    '';
}
