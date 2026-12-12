{ ... }:
let
  dispatchers = {
    exec = command: "hl.dsp.exec_cmd(${builtins.toJSON command})";
    focus = {
      workspace = workspace: "hl.dsp.focus({ workspace = \"${workspace}\" })";
      direction = direction: "hl.dsp.focus({ direction = \"${direction}\" })";
    };
    workspace.toggle_magic = "hl.dsp.workspace.toggle_special(\"magic\")";
    window = {
      drag = "hl.dsp.window.drag()";
      resize = "hl.dsp.window.resize()";
      close = "hl.dsp.window.close()";
      float = "hl.dsp.window.float({ action = \"toggle\" })";
      fullscreen = mode: "hl.dsp.window.fullscreen({ mode = \"${mode}\", action = \"toggle\" })";
      move.workspace = workspace: "hl.dsp.window.move({ workspace = \"${workspace}\" })";
    };
  };
in
{
  local.hyprland = {
    enable = true;

    config = {
      general = {
        gaps_in = 0;
        gaps_out = 0;
      };
    };

    exec-once = [
      "hyprctl setcursor breeze_cursors 24"
      "wleave --service"
      ''
        until busctl --user status org.kde.StatusNotifierWatcher; do
          sleep 0.2
        done
        vesktop --start-minimized &
        blueman-applet &
        element-desktop --hidden &
      ''
      "pear-desktop"
    ];

    env = {
      XCURSOR_SIZE = "24";
      LIBVA_DRIVER_NAME = "nvidia";
      XDG_SESSION_TYPE = "wayland";
      __GLX_VENDOR_LIBRARY_NAME = "nvidia";
      WLR_NO_HARDWARE_CURSORS = "1";
      EDITOR = "subl";
      TERM = "wezterm";
    };

    monitors = [
      {
        output = "DP-1";
        mode = "2560x1440@144";
      }
      {
        output = "HDMI-A-1";
        mode = "1360x768@60";
        position = "2560x672";
      }
    ];

    binds = {
      "SUPER + mouse:272" = dispatchers.window.drag;
      "SUPER + mouse:273" = dispatchers.window.resize;
      "SUPER + ALT + UP" = dispatchers.window.move.workspace "+1";
      "SUPER + ALT + DOWN" = dispatchers.window.move.workspace "-1";
      "SUPER + ALT + RIGHT" = dispatchers.focus.workspace "+1";
      "SUPER + ALT + LEFT" = dispatchers.focus.workspace "-1";
      "SUPER + S" = dispatchers.workspace.toggle_magic;
      "SUPER + V" = dispatchers.window.fullscreen "maximized";
      "SUPER + L" = dispatchers.exec "loginctl lock-session";
      "SUPER + F" = dispatchers.exec "zen-beta";
      "SUPER + SHIFT + S" = dispatchers.exec "grimblast copy area";
      "SUPER + T" = dispatchers.exec "wezterm";
      "SUPER + C" = dispatchers.window.close;
      "SUPER + LEFT" = dispatchers.focus.direction "left";
      "SUPER + RIGHT" = dispatchers.focus.direction "right";
      "SUPER + UP" = dispatchers.focus.direction "up";
      "SUPER + DOWN" = dispatchers.focus.direction "down";
      "SUPER + W" = dispatchers.window.float;
      "SUPER + SUPER_L" = {
        dispatcher = dispatchers.exec "qs ipc call shell launcherActivate";
        flags = { release = true; };
      };
      "SUPER + P" = dispatchers.exec "wleave";
      "SUPER + SHIFT + F" = dispatchers.window.fullscreen "fullscreen";
      "XF86AudioPlay" = dispatchers.exec "playerctl play-pause";
      "XF86AudioNext" = dispatchers.exec "playerctl next";
      "XF86AudioPrev" = dispatchers.exec "playerctl previous";
    };

  };
}
