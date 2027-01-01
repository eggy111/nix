# modules/services/gitea.nix
{ config, lib, ... }:
let
  cfg = config.custom.gitea;
in
{
  options.custom.gitea = {
    enable = lib.mkEnableOption "Gitea git server";

    port = lib.mkOption {
      type = lib.types.port;
      default = 3000;
      description = "Port the Gitea web UI listens on.";
    };

    domain = lib.mkOption {
      type = lib.types.str;
      default = "192.168.4.220";
      description = "buh";
    };
  };
  config = lib.mkIf cfg.enable {
    services.gitea = {
      enable = true;
      stateDir = "/mnt/media/photos";
      database.type = "sqlite3";

      user = "eggy";
      group = "media";

      settings = {
        server = {
          HTTP_ADDR = "0.0.0.0";
          HTTP_PORT = cfg.port;
          ROOT_URL = "http://${cfg.domain}:${toString cfg.port}/";
          # Built-in SSH server is left off for now; HTTP cloning first.
        };
      };

      dump = {
        enable = true;
        # interval =
        file = "gitea-dump";
        backupDir = "/mnt/gitea/backup/gitea";
      };

    };
    networking.firewall.allowedTCPPorts = [ cfg.port ];
  };
}
