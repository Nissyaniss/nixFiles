{ sources, ... }: {
  imports = [
    (sources.agenix + "/modules/age.nix")
  ];

  age.identityPaths = [ "/home/nissya/.ssh/id_ed25519" ];

  age.secrets.searxng-secret-key.file = ../../../../secrets/searxng-secret-key.age;
  age.secrets.copyparty-nissya-password = {
    file = ../../../../secrets/copyparty-nissya-password.age;
    owner = "copyparty";
    group = "copyparty";
    mode = "0400";
  };
  age.secrets.app-for-my-mom-htpasswd = {
    file = ../../../../secrets/app-for-my-mom-htpasswd.age;
    owner = "nginx";
    group = "nginx";
    mode = "0400";
  };

  # === nixflix ===

  # sonarr

  age.secrets."nixflix/sonarr/api_key".file = ../../../../secrets/nixflix/sonarr/api_key.age;
  age.secrets."nixflix/sonarr/password".file = ../../../../secrets/nixflix/sonarr/password.age;

  # radarr

  age.secrets."nixflix/radarr/api_key".file = ../../../../secrets/nixflix/radarr/api_key.age;
  age.secrets."nixflix/radarr/password".file = ../../../../secrets/nixflix/radarr/password.age;

  # lidarr

  age.secrets."nixflix/lidarr/api_key".file = ../../../../secrets/nixflix/lidarr/api_key.age;
  age.secrets."nixflix/lidarr/password".file = ../../../../secrets/nixflix/lidarr/password.age;

  # prowlarr

  age.secrets."nixflix/prowlarr/api_key".file = ../../../../secrets/nixflix/prowlarr/api_key.age;
  age.secrets."nixflix/prowlarr/password".file = ../../../../secrets/nixflix/prowlarr/password.age;

  # jellyfin

  age.secrets."nixflix/jellyfin/api_key".file = ../../../../secrets/nixflix/jellyfin/api_key.age;
  age.secrets."nixflix/jellyfin/admin_password".file = ../../../../secrets/nixflix/jellyfin/admin_password.age;
  age.secrets."nixflix/jellyfin/nissya_password".file = ../../../../secrets/nixflix/jellyfin/nissya_password.age;

  # seer

  age.secrets."nixflix/seerr/api_key".file = ../../../../secrets/nixflix/seerr/api_key.age;

  # navidrome

  age.secrets."nixflix/navidrome/admin_password".file = ../../../../secrets/nixflix/navidrome/admin_password.age;
  age.secrets."nixflix/navidrome/nissya_password".file = ../../../../secrets/nixflix/navidrome/nissya_password.age;

  # pinchflat

  age.secrets."nixflix/pinchflat/env".file = ../../../../secrets/nixflix/pinchflat/env.age;

  # qbittorrent

  age.secrets."nixflix/qbittorrent/password".file = ../../../../secrets/nixflix/qbittorrent/password.age;

  # slskd

  age.secrets."nixflix/slskd/password".file = ../../../../secrets/nixflix/slskd/password.age;
  age.secrets."nixflix/slskd/api_key".file = ../../../../secrets/nixflix/slskd/api_key.age;

  # soulseek

  age.secrets."nixflix/soulseek/password".file = ../../../../secrets/nixflix/soulseek/password.age;

  # aurral

  age.secrets."nixflix/aurral/api_key".file = ../../../../secrets/nixflix/aurral/api_key.age;
  age.secrets."nixflix/aurral/admin_password".file = ../../../../secrets/nixflix/aurral/admin_password.age;
  age.secrets."nixflix/aurral/nissya_password".file = ../../../../secrets/nixflix/aurral/nissya_password.age;
}
