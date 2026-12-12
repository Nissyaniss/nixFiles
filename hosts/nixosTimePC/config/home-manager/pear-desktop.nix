{ lib
, sources
, osConfig
, pkgs
, ...
}:
let
  pear-desktop-nix = sources.pear-desktop-nix;
in
{
  imports = [
    (import "${pear-desktop-nix}/nix/homeManagerModule" {
      pearLib = import "${pear-desktop-nix}/nix/lib" { inherit lib; };
    })
  ];

  services.rescrobbled = {
    enable = true;
    settings = {
      listenbrainz-token-file = osConfig.age.secrets.listenbrainz-token.path;
      player-whitelist = [ "YoutubeMusic" ];
    };
  };

  programs.pear-desktop = {
    enable = true;
    package = (pkgs.pear-desktop.overrideAttrs {
      src = pkgs.fetchFromGitHub {
        owner = "Nissyaniss";
        repo = "pear-desktop";
        rev = "fix-maximize-hidden";
        hash = "sha256-XpoJ6ry4zshZtfM4eCbhdT9IpyNZAhSPahgwDhVQZt4=";
      };
    });
    options = {
      likeButtons = "hide";
      removeUpgradeButton = true;
      resumeOnStart = true;
      startingPage = "Library";
      tray = true;
      overrideUserAgent = false;
      appVisible = false;
    };
    plugins = {
      album-color-theme = {
        enable = true;
        enableSeekbar = true;
      };
      ambient-mode = {
        enable = true;
      };
      disable-autoplay = {
        enable = true;
        applyOnce = true;
      };
      discord = {
        enable = true;
        activityTimeoutTime = 300;
      };
      downloader = {
        enable = true;
      };
      lyrics-genius = {
        enable = true;
        romanizedLyrics = true;
      };
      music-together = {
        enable = true;
      };
      navigation = {
        enable = true;
      };
      shortcuts = {
        enable = true;
      };
      skip-disliked-songs = {
        enable = true;
      };
      synced-lyrics = {
        enable = true;
      };
      unobtrusive-player = {
        enable = true;
      };
      video-toggle = {
        enable = true;
      };
      do-not-track = {
        enable = true;
      };
    };
  };

}
