{ ... }: {
  imports = [
    ./searxng.nix
    ./nginx.nix
    ./copyparty.nix
  ];
}
