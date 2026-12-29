{ ... }: {
  imports = [
    ./nix.nix
    ./networking.nix
    ./user.nix
    ./services
    ./agenix.nix
    ./programs.nix
  ];
}
