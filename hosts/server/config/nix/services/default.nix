{ ... }: {
  imports = [
    ./searxng.nix
    ./nginx.nix
    ./copyparty.nix
    ./nixflix.nix
    ./uptime-kuma.nix
  ];
}
