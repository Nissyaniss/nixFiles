{ ... }: {
  networking = {
    useDHCP = false;

    interfaces.ens3.ipv4.addresses = [
      {
        address = "92.60.37.8"; # oh no my ip is public
        prefixLength = 22;
      }
    ];

    defaultGateway = {
      address = "92.60.36.1"; # not my gateway too
      interface = "ens3";
    };

    nameservers = [
      "1.1.1.1"
      "8.8.8.8"
    ];

    firewall.allowedTCPPorts = [
      80
      443
      22
    ];
  };
}
