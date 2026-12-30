{
  pkgs,
  sources,
  config,
  ...
}: {
  imports = [
    (sources.copyparty + "/contrib/nixos/modules/copyparty.nix")
  ];

  environment.systemPackages = with pkgs; [
    copyparty
  ];

  services.copyparty = {
    enable = true;

    settings = {
      # version control
      vc-url = "https://api.copyparty.eu/advisories"; # url to check
      vc-age = 3; # check every 3h
      vc-exit = true; # exit if version is vulnerable

      e2dsa = true;
      dedup = true;
      shr = "/shares";
    };

    accounts = {
      nissya.passwordFile = config.age.secrets.copyparty-nissya-password.path;
    };

    volumes = {
      "/Nissya" = {
        path = "/mnt/copyparty";
        access = {
          rwmd = ["nissya"];
        };
      };
    };
  };
}
