{ pkgs, sources, ... }:
let
  agenix = pkgs.callPackage (sources.agenix + "/pkgs/agenix.nix") { };
in
{
  environment.systemPackages = with pkgs;
    [
      fastfetch
      git
      (python3.withPackages (ps: [ ps.psutil ]))
      killall
      openssl
      jq
      zip
      unzip
      npins
      agenix
    ];
}
