let
  nissya = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBjLKbqiwlFp4ZW6n5i9j32x9fWu0ZVuqh6+Nj20sy/4";
in
{
  "listenbrainz-token.age".publicKeys = [ nissya ];
}
