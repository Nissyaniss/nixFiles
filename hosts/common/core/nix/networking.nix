{ ... }: {
  networking = {
    nameservers = [
      "1.1.1.1" # Cloudflare
      "1.0.0.1" # Cloudflare
      "174.138.21.128" # Tiarap
      "188.166.206.224" # Tiarap
    ];
    # fuck internet provider dns
    networkmanager.dns = "none";

    dhcpcd.extraConfig = "nohook resolv.conf";
  };

}
