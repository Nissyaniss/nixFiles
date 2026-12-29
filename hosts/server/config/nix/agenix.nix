{ sources, ... }: {
  imports = [
    (sources.agenix + "/modules/age.nix")
  ];

  age.identityPaths = [ "/home/nissya/.ssh/id_ed25519" ];

  age.secrets.searxng-secret-key.file = ../../../../secrets/searxng-secret-key.age;
}

