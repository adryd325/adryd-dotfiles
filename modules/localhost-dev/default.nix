{ ar_dir, lib, ... }: {
  security.pki.certificates = [
    # https://github.com/NixOS/nixpkgs/issues/576544
    (lib.readFile ./root.pem)
    (lib.readFile ./mitmproxy-ca-cert.pem)
  ];
  networking.extraHosts = ''
    ## humber-online-labs-platform
    # Keycloak via Traefik
    127.0.0.1 keycloak.a.internal
    # Proxmox via Traefik
    127.0.0.1 pve.a.internal pveconsole.a.internal pvevnc.a.internal
    # Platform via Traefik
    127.0.0.1 platform.a.internal
    # Traefik dashboard
    127.0.0.1 dashboard.a.internal
    # platform-postgres
    127.0.0.1 platform-postgres
  '';
}
