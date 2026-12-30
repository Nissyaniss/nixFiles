let
  nissya = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBjLKbqiwlFp4ZW6n5i9j32x9fWu0ZVuqh6+Nj20sy/4";
  nissya-server = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIF8AkMVFnTinZbzImEus8dtGdxoG3s1g867vM0WMNHiJ nissya@nixos";
in
{
  "listenbrainz-token.age".publicKeys = [ nissya ];
  "searxng-secret-key.age".publicKeys = [ nissya-server ];
  "copyparty-nissya-password.age".publicKeys = [ nissya-server ];
  "app-for-my-mom-htpasswd.age".publicKeys = [ nissya-server ];

  # === nixflix ===

  # sonarr

  "nixflix/sonarr/api_key.age".publicKeys = [ nissya-server ];
  "nixflix/sonarr/password.age".publicKeys = [ nissya-server ];

  # radarr

  "nixflix/radarr/api_key.age".publicKeys = [ nissya-server ];
  "nixflix/radarr/password.age".publicKeys = [ nissya-server ];

  # lidarr

  "nixflix/lidarr/api_key.age".publicKeys = [ nissya-server ];
  "nixflix/lidarr/password.age".publicKeys = [ nissya-server ];

  # prowlarr

  "nixflix/prowlarr/api_key.age".publicKeys = [ nissya-server ];
  "nixflix/prowlarr/password.age".publicKeys = [ nissya-server ];

  # jellyfin

  "nixflix/jellyfin/api_key.age".publicKeys = [ nissya-server ];
  "nixflix/jellyfin/admin_password.age".publicKeys = [ nissya-server ];
  "nixflix/jellyfin/nissya_password.age".publicKeys = [ nissya-server ];

  # seer

  "nixflix/seerr/api_key.age".publicKeys = [ nissya-server ];

  # navidrome

  "nixflix/navidrome/admin_password.age".publicKeys = [ nissya-server ];
  "nixflix/navidrome/nissya_password.age".publicKeys = [ nissya-server ];

  # pinchflat

  "nixflix/pinchflat/env.age".publicKeys = [ nissya-server ];

  # qbittorrent

  "nixflix/qbittorrent/password.age".publicKeys = [ nissya-server ];

  # slskd

  "nixflix/slskd/password.age".publicKeys = [ nissya-server ];
  "nixflix/slskd/api_key.age".publicKeys = [ nissya-server ];

  # soulseek

  "nixflix/soulseek/password.age".publicKeys = [ nissya-server ];

  # aurral

  "nixflix/aurral/api_key.age".publicKeys = [ nissya-server ];
  "nixflix/aurral/admin_password.age".publicKeys = [ nissya-server ];
  "nixflix/aurral/nissya_password.age".publicKeys = [ nissya-server ];
}
