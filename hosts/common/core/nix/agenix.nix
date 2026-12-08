{ sources, ... }: {
  imports = [
    (sources.agenix + "/modules/age.nix")
  ];

  services.openssh = {
    enable = true;
  };

  age.identityPaths = [ "/home/nissya/.ssh/id_ed25519" ];

  age.secrets.listenbrainz-token.file = ../../../../secrets/listenbrainz-token.age;
}
