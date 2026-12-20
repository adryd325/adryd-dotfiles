let
  AUTHENTIK_IMAGE = "ghcr.io/goauthentik/server";
  AUTHENTIK_TAG = "2026.11.0";
  PG_DB = "authentik";
  PG_USER = "authentik";
in
{

  services.postgresql = {
    enable = true;
    ensureDatabases = [ "authentik" ];
    ensureUsers = [
      {
        name = "authentik";
        ensureDBOwnership = true;
      }
    ];
  };

  virtualisation.oci-containers.containers = {
    authentik-server = {
      cmd = "server";

      environment = {
        "AUTHENTIK_POSTGRESQL__HOST" = "postgresql";
        "AUTHENTIK_POSTGRESQL__NAME" = "${PG_DB: -authentik}";
        "AUTHENTIK_POSTGRESQL__PASSWORD" = "${PG_PASS}";
        "AUTHENTIK_POSTGRESQL__USER" = "${PG_USER: -authentik}";
        "AUTHENTIK_SECRET_KEY" = "${AUTHENTIK_SECRET_KEY}";
      };

      image = "${AUTHENTIK_IMAGE}:${AUTHENTIK_TAG}";

      ports = [
        "9000:9000"
        "9443:9443"
      ];

      autoRemoveOnStop = false;

      extraOptions = [
        "--restart=unless-stopped"
      ];

      volumes = [
        "/var/lib/authentik/data:/data"
        "/var/lib/authentik/custom-templates:/custom-templates"
      ];
    };

    authentik-worker = {
      cmd = "worker";

      environment = {
        "AUTHENTIK_POSTGRESQL__HOST" = "postgresql";
        "AUTHENTIK_POSTGRESQL__NAME" = "${PG_DB: -authentik}";
        "AUTHENTIK_POSTGRESQL__PASSWORD" = "${PG_PASS}";
        "AUTHENTIK_POSTGRESQL__USER" = "${PG_USER: -authentik}";
        "AUTHENTIK_SECRET_KEY" = "${AUTHENTIK_SECRET_KEY}";
      };

      image = "${AUTHENTIK_IMAGE}:${AUTHENTIK_TAG}";

      autoRemoveOnStop = false;

      extraOptions = [
        "--restart=unless-stopped"
      ];

      volumes = [
        "/var/run/docker.sock:/var/run/docker.sock"
        "/var/lib/authentik/data:/data"
        "/var/lib/authentik/custom-templates:/custom-templates"
        "/var/lib/authentik/certs:/certs"
      ];
    };
  };
}
