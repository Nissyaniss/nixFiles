{ config, ... }: {
  security.acme = {
    acceptTerms = true;
    defaults.email = "nissya@tutamail.com";

    certs."shittydomain.company" = {
      domain = "jellyfin.shittydomain.company";

      webroot = "/var/lib/acme/acme-challenge";
      group = "nginx";

      extraDomainNames = [
        "lidarr.shittydomain.company"
        "navidrome.shittydomain.company"
        "prowlarr.shittydomain.company"
        "qbittorrent.shittydomain.company"
        "radarr.shittydomain.company"
        "seerr.shittydomain.company"
        "sonarr.shittydomain.company"
      ];
    };

  };

  # template because i'm dumb
  #
  # virtualHosts."url" = {
  #   enableACME = true; # Let's Encrypt
  #   forceSSL = true;
  #   http2 = true;

  #   basicAuthFile = config.age.secrets."htpasswd".path; # generate using htpasswd then paste into agenix

  #   locations."/" = {
  #     proxyPass = "http://127.0.0.1:8888";
  #     proxyWebsockets = true;
  #   };
  # };

  services.nginx = {
    enable = true;
    recommendedProxySettings = true;
    recommendedTlsSettings = true;

    virtualHosts."search.shittydomain.company" = {
      enableACME = true;
      forceSSL = true;

      locations."/" = {
        proxyPass = "http://127.0.0.1:8888";
      };
    };

    virtualHosts."copyparty.shittydomain.company" = {
      enableACME = true;
      forceSSL = true;

      locations."/" = {
        proxyPass = "http://127.0.0.1:3923";
      };

      extraConfig = ''
        client_max_body_size 10g;
      '';
    };

    virtualHosts."facture.shittydomain.company" = {
      enableACME = true;
      forceSSL = true;

      locations."/" = {
        proxyPass = "http://127.0.0.1:3000";
      };

      basicAuthFile = config.age.secrets.app-for-my-mom-htpasswd.path;
    };

    virtualHosts."uptime.shittydomain.company" = {
      enableACME = true;
      forceSSL = true;

      locations."/" = {
        proxyPass = "http://127.0.0.1:3001";
      };
    };
  };
}
