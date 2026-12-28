{ ... }:
{
  imports = [
    ./hardware.nix
    ../common/core/nix
    # ./config/nix
    ../../modules/nix
  ];

  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;

  home-manager.users.nissya = {
    imports = [
      ../../modules/home-manager
      # ./config/home-manager
      ../common/core/home-manager
    ];
  };
}
