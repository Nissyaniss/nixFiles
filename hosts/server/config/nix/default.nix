{ ... }: {
  imports = [
    ./nix.nix
    ./networking.nix
    ./user.nix
    ./services
  ];
}
