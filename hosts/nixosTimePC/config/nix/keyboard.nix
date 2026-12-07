{ pkgs
, ...
}: {
  services.udev.packages = [
    (pkgs.writeTextDir "lib/udev/rules.d/70-epomaker-hid.rules" ''
      KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0c45", ATTRS{idProduct}=="8006", MODE="0660", TAG+="uaccess", TAG+="udev-acl"
    '')
  ];
}
