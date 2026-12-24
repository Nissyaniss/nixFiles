{ pkgs, ... }: {
  programs.steam.enable = true;
  services.gvfs.enable = true;
  services.ratbagd.enable = true;
  services.transmission.enable = true;
  programs.niri = {
    package =
      (pkgs.niri.overrideAttrs (_: {
        src = pkgs.fetchFromGitHub {
          owner = "niri-wm";
          repo = "niri";
          rev = "c8c137d15ad550a5b955b6079d8cae53525df57a";
          hash = "sha256-mxEbvDM71YkPCQGufO6RPLfsL7vFPCm5AKk9u2aEMTM=";
        };
        cargoHash = "sha256-/ZgyI0qVnU6BwN8sSychs7Asuj3gg/KqETu2bqFKZLc=";
      }));
    enable = true;
  };

  services.flatpak.enable = true;
}
