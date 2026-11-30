{
  pkgs,
  lib,
  self,
  system,
  username,
  ...
}:
let
  mkEntry = (
    branch: discordName: {
      name = "Moonlight ${discordName}";
      exec = "${
        lib.getExe' self.packages.${system}.moonlight-launcher "moonlight-${branch}"
      } --local /home/${username}/_/moonlight/dist/injector.js %U";
      icon = "discord";
      comment = "Moonlight for Discord ${discordName}";
      categories = [
        "Network"
        "InstantMessaging"
      ];
      settings = {
        StartupWMClass = "moonlight-${lib.toLower discordName}";
      };
    }
  );
in
{
  # TODO: Add environment variable AR_GL_VM_OPTS="-device virtio-vga-gl,hostmem=4G -display spice-app,gl=on -vga none"
  xdg.desktopEntries = {
    moonlight = mkEntry "stable" "Stable";
    moonlight-canary = mkEntry "canary" "Canary";
  };
}
