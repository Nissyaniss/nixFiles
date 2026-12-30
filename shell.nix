let
  pkgs = import <nixpkgs> {
    config = {};
    overlays = [];
  };
in
  pkgs.mkShell {
    packages = with pkgs; [
      statix
      kdePackages.qtdeclarative
      nib
      alejandra
      shfmt
      prettier
      nixpkgs-fmt
    ];
  }
