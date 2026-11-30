# Glitter!! stuff that adds zero functionality but is pretty
{ lib, ... }: {
  boot.initrd.systemd.services.bootText = {
    description = "Introduction";
    serviceConfig.Type = "oneshot";
    wantedBy = [ "initrd.target" ];

    unitConfig = {
      DefaultDependencies = false;
    };

    script = lib.strings.fileContents ./boot.sh;
  };

  environment.etc."issue".text = lib.strings.fileContents ./issue.ans;
  # Hide hostname in getty so that hostname in issue isnt redundant
  services.getty.extraArgs = [ "--nohostname" ];
}
