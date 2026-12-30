{ ... }: {
  programs.steam.enable = true;
  services.gvfs.enable = true;
  services.ratbagd.enable = true;
  services.transmission.enable = true;
  programs.niri = {
    enable = true;
  };

  services.flatpak.enable = true;
}
