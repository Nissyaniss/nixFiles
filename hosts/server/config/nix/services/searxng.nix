{ lib, config, ... }: {
  services.searx = {
    enable = true;
    redisCreateLocally = true;
    settings = {
      general = {
        instance_name = "Shitty Search";
        donation_url = false;
        contact_url = false;
        privacypolicy_url = false;
        enable_metrics = false;
      };

      ui = {
        default_locale = "";
        query_in_title = true;
        default_theme = "simple";
        theme_args.simple_style = "dark";
      };

      search = {
        safe_search = 0;
        autocomplete = "duckduckgo";
        formats = [ "html" ];
      };

      engines = lib.mapAttrsToList (name: value: { inherit name; } // value) {
        # https://docs.searxng.org/user/configured_engines.html

        # === general ===

        # currency
        "currency".disabled = false; # default

        # translate
        "lingva".disabled = false; # default
        "mozhi".disabled = false;
        "mymemory translated".disabled = true;

        # web
        "bing".disabled = false;
        "brave".disabled = false;
        "duckduckgo".disabled = false; # default
        "google".disabled = false;
        "google cse".disabled = false; # default

        # wikimedia
        # default

        # without subgrouping
        "wikidata".disabled = false; # default
        "wikipedia".disabled = false; # default

        # === images ===

        # icons
        "devicons".disabled = false;
        "lucide".disabled = false;
        "material icons".disabled = false;

        # web
        "bing images".disabled = false; # default
        "brave.images".disabled = false; # default
        "google cse images".disabled = false; # default
        "google images".disabled = false;

        # without subgrouping
        "duckduckgo images".disabled = false; # default
        "pinterest".disabled = true;
        "wikicommons.images".disabled = false; #default

        # === videos ===

        # web
        "bing.videos".disabled = false; # default
        "brave.videos".disabled = false; # default
        "google.videos".disabled = false; # default

        # without subgrouping
        "dailymotion".disabled = true;
        "duckduckgo videos".disabled = false; # default
        "sepiasearch".disabled = false; # default
        "vimeo".disabled = true;
        "wikicommons.videos".disabled = false; # default
        "youtube".disabled = false; # default

        # === news ===

        # wikimedia
        "wikinews".disabled = true; # is closed

        # without subgrouping
        "bing news".disabled = false; # default
        "brave.news".disabled = false; # default
        "duckduckgo news".disabled = false; # default
        "google news".disabled = false; # default
        "reuters".disabled = false; # default

        # === map ===
        "openstreetmap".disabled = false; # default
        "photon".disabled = false; # default

        # === music ===

        # lyrics
        "genius".disabled = false; # default
        "radio browser".disabled = true;

        # without subgrouping
        "bandcamp".disabled = false; # default
        "mixcloud".disabled = true;
        "soundcloud".disabled = false; # default
        "wikicommons.audio".disabled = false; # default
        # "youtube".disabled = false; # default, can't rewrite it because of nix

        # === it ===

        # apps
        "apk mirror".disabled = false;
        "fdroid".disabled = false;

        # packages
        "pypi".disabled = true;

        # q&a
        "askubuntu".disabled = true;
        "stackoverflow".disabled = false; # default
        "superuser".disabled = false; # default

        # repos
        "codeberg".disabled = false;
        "github".disabled = false; # default
        "gitlab".disabled = false;

        # software_wikis
        "arch linux wiki".disabled = false; # default
        "gentoo".disabled = true;
        "nixos wiki".disabled = false;

        # without subgrouping
        "mankier".disabled = false; # default
        "mdn".disabled = false;

        # === science ===

        # scientific_publications
        "arxiv".disabled = true;
        "europepmc".disabled = true;
        "google scholar".disabled = true;
        "pubmed".disabled = true;
        "semantic scholar".disabled = true;

        # wikimedia
        # default

        # without subgrouping
        "openairedatasets".disabled = true;
        "openairepublications".disabled = true;
        "pdbe".disabled = true;

        # === files ===

        # books
        # default

        # without subgrouping
        "bt4g".disabled = true;
        "kickass".disabled = true;
        "piratebay".disabled = true;
        "solidtorrents".disabled = true;
        "wikicommons.files".disabled = true;

        # === social media ===
        "lemmy comments".disabled = true;
        "lemmy communities".disabled = true;
        "lemmy posts".disabled = true;
        "lemmy users".disabled = true;
        "mastodon hashtags".disabled = true;
        "mastodon users".disabled = true;
        "tootfinder".disabled = true;
      };

      server = {
        base_url = "https://search.shittydomain.company";
        bind_address = "127.0.0.1";
        port = 8888;
        limiter = true;
        public_instance = true;
        image_proxy = true;
        secret_key = config.age.secrets.searchxng-secret-key.path;
      };
    };
  };
}
