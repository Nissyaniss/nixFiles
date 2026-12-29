{ ... }: {
  imports = [
    ./searxng.nix
    ./nginx.nix
    ./copyparty.nix
    ./uptime-kuma.nix
  ];
}
