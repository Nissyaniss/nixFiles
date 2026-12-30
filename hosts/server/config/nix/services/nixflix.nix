{
  pkgs,
  sources,
  config,
  ...
}: let
  nixflix = import sources.nixflix {inherit pkgs;};
in {
  imports = [
    nixflix.nixosModules.default
  ];

  environment.systemPackages = with pkgs; [
    unrar
  ];

  nixflix = {
    enable = true;
    mediaDir = "/mnt/media";
    stateDir = "/mnt/.state";
    mediaUsers = ["nissya"];

    theme = {
      enable = true;
      name = "dracula";
    };

    nginx = {
      enable = true;
      domain = "shittydomain.company";
      enableACME = true;
      forceSSL = true;
    };

    postgres.enable = true;

    flaresolverr.enable = true;

    torrentClients.qbittorrent = {
      enable = true;
      password._secret = config.age.secrets."nixflix/qbittorrent/password".path;
      serverConfig = {
        LegalNotice.Accepted = true;
        Preferences.WebUI = {
          Username = "admin";
          Password_PBKDF2 = "@ByteArray(zsmQDQZ7jaOoiNLrmtKjxA==:4Ary3Kw6lPGuFHG7MLyFAWG3Ij+brbnDsLxxeScynCmfhRLFNyaM2CjfTvZ0BihS78OWHbR8f2vf8D//zFetcw==)";
        };
      };
    };

    sonarr = {
      enable = true;
      config = {
        apiKey._secret = config.age.secrets."nixflix/sonarr/api_key".path;
        hostConfig.password._secret = config.age.secrets."nixflix/sonarr/password".path;
      };
    };

    radarr = {
      enable = true;
      config = {
        apiKey._secret = config.age.secrets."nixflix/radarr/api_key".path;
        hostConfig.password._secret = config.age.secrets."nixflix/radarr/api_key".path;
      };
    };

    recyclarr = {
      enable = true;
      cleanupUnmanagedProfiles.enable = true;
    };

    lidarr = {
      enable = true;
      config = {
        apiKey._secret = config.age.secrets."nixflix/lidarr/api_key".path;
        hostConfig.password._secret = config.age.secrets."nixflix/lidarr/api_key".path;
      };
    };

    prowlarr = {
      enable = true;
      config = {
        apiKey._secret = config.age.secrets."nixflix/prowlarr/api_key".path;
        hostConfig.password._secret = config.age.secrets."nixflix/prowlarr/password".path;
        indexers = [
          {
            enable = true;
            name = "Nyaa.si";
            baseUrl = "https://nyaa.si/";
            radarr_compatibility = true;
            sonarr_compatibility = true;
          }
          {
            enable = true;
            name = "YTS";
            baseUrl = "https://yts.bz/";
          }
          {
            enable = true;
            name = "The Pirate Bay";
            baseUrl = "https://thepiratebay.org/";
          }
          {
            enable = true;
            name = "LimeTorrents";
            baseUrl = "https://www.limetorrents.fun/";
          }
        ];
      };
    };

    jellyfin = {
      enable = true;
      apiKey._secret = config.age.secrets."nixflix/jellyfin/api_key".path;
      users = {
        Admin = {
          mutable = false;
          policy.isAdministrator = true;
          password._secret = config.age.secrets."nixflix/jellyfin/admin_password".path;
        };
        Nissya = {
          mutable = true;
          policy.isAdministrator = false;
          password._secret = config.age.secrets."nixflix/jellyfin/nissya_password".path;
        };
      };
    };

    seerr = {
      enable = true;
      apiKey._secret = config.age.secrets."nixflix/seerr/api_key".path;
    };

    navidrome = {
      enable = true;
      users = {
        "Admin" = {
          # name displayed in the UI
          userName = "admin"; # username used to login
          isAdmin = true;
          password._secret = config.age.secrets."nixflix/navidrome/admin_password".path;
        };
        "Nissya" = {
          userName = "nissya";
          isAdmin = false;
          password._secret = config.age.secrets."nixflix/navidrome/nissya_password".path;
        };
      };
      settings = {
        MusicFolder = "/mnt/media/music";
      };
    };

    slskd = {
      enable = true;

      vpn.enable = false; # because its true by default ?

      username = "admin";
      password._secret = config.age.secrets."nixflix/slskd/password".path;
      apiKey._secret = config.age.secrets."nixflix/slskd/api_key".path;
      settings.soulseek = {
        username = "admin";
        password._secret = config.age.secrets."nixflix/soulseek/password".path;
      };
    };

    aurral = {
      enable = true;

      apiKey._secret = config.age.secrets."nixflix/aurral/api_key".path;
      settings.users = {
        admin = {
          username = "Admin";
          role = "admin";
          password._secret = config.age.secrets."nixflix/aurral/admin_password".path;
        };
        nissya = {
          username = "Nissya";
          role = "user";
          password._secret = config.age.secrets."nixflix/aurral/nissya_password".path;
        };
      };
    };

    pinchflat = {
      enable = true;
      secretsFile = config.age.secrets."nixflix/pinchflat/env".path;
    };
  };
}
