_: {
  services.wpaperd = {
    enable = true;
    settings = {
      default = {
        path = "${./wallpapers}";
        duration = "30m";
        sorting = "ascending";
      };
    };
  };
}

