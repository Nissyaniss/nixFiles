{ sources, ... }: {
  imports = [
    (sources.agenix + "/modules/age.nix")
  ];

  age.identityPaths = [ "/home/nissya/.ssh/id_ed25519" ];

  age.secrets.searchxng-secret-key.file = ../../../../secrets/searchxng-secret-key.age;
}

