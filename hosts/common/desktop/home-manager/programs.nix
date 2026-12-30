{
  pkgs,
  config,
  ...
}: {
  services.swayidle = {
    enable = true;
    timeouts = [
      {
        # lock
        timeout = 900;
        command = ''${pkgs.systemd}/bin/loginctl lock-session "$(${pkgs.systemd}/bin/loginctl show-user "$USER" -p Display --value)"'';
      }
      {
        # power off monitors
        timeout = 899;
        command = "${pkgs.niri}/bin/niri msg action power-off-monitors";
      }
    ];
    events = {
      "lock" = "${config.programs.quickshell.package}/bin/qs ipc call shell lockActivate";
    };
  };
}
