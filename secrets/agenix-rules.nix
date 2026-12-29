let
  nissya = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBjLKbqiwlFp4ZW6n5i9j32x9fWu0ZVuqh6+Nj20sy/4";
  nissya-server = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIF8AkMVFnTinZbzImEus8dtGdxoG3s1g867vM0WMNHiJ nissya@nixos";
in
{
  "listenbrainz-token.age".publicKeys = [ nissya ];
  "searxng-secret-key.age".publicKeys = [ nissya-server ];
  "copyparty-nissya-password.age".publicKeys = [ nissya-server ];
  "app-for-my-mom-htpasswd.age".publicKeys = [ nissya-server ];
}
