{ ... }: {
  users.users.nissya = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];

    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBjLKbqiwlFp4ZW6n5i9j32x9fWu0ZVuqh6+Nj20sy/4 nissya@nixos" # main pc
    ];
  };
}
