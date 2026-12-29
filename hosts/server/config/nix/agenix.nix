{ sources, ... }: {
  imports = [
    (sources.agenix + "/modules/age.nix")
  ];

  age.identityPaths = [ "/home/nissya/.ssh/id_ed25519" ];

  age.secrets.searxng-secret-key.file = ../../../../secrets/searxng-secret-key.age;
  age.secrets.copyparty-nissya-password = {
    file = ../../../../secrets/copyparty-nissya-password.age;
    owner = "copyparty";
    group = "copyparty";
    mode = "0400";
  };
  age.secrets.app-for-my-mom-htpasswd = {
    file = ../../../../secrets/app-for-my-mom-htpasswd.age;
    owner = "nginx";
    group = "nginx";
    mode = "0400";
  };
}

