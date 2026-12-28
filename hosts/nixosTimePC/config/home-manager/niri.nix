{ pkgs, ... }:
{
  wayland.windowManager.niri = {
    enable = true;
    package = (pkgs.niri.overrideAttrs (_: {
      src = pkgs.fetchFromGitHub {
        owner = "niri-wm";
        repo = "niri";
        rev = "c8c137d15ad550a5b955b6079d8cae53525df57a";
        hash = "sha256-mxEbvDM71YkPCQGufO6RPLfsL7vFPCm5AKk9u2aEMTM=";
      };
      cargoHash = "sha256-/ZgyI0qVnU6BwN8sSychs7Asuj3gg/KqETu2bqFKZLc=";
    }));

    settings = {
      layout = {
        gaps = 4;
        default-column-width.proportion = 0.5;
        fullscreen-backdrop-color = "transparent";
      };
      prefer-no-csd = { };
      hotkey-overlay = {
        skip-at-startup = { };
      };
      binds = {
        "Super+T" = {
          _props.repeat = false;
          spawn = [ "wezterm" ];
        };
        "Mod+F".spawn = [ "zen-beta" ];
        "Mod+C".close-window = { };
        "Mod+Shift+WheelScrollUp".focus-column-left = { };
        "Mod+Shift+WheelScrollDown".focus-column-right = { };
        "Alt+Shift+WheelScrollUp".focus-column-left = { }; # i use both for the moment because i'm dumb
        "Alt+Shift+WheelScrollDown".focus-column-right = { };
        "Mod".release.spawn = [ "qs" "ipc" "call" "shell" "launcherActivate" ];
        "Mod+L".spawn = [ "loginctl" "lock-session" ];
        "Mod+Shift+S".spawn-sh = ''grim -g "$(slurp)" - | wl-copy -t image/png'';
        "Mod+V".maximize-window-to-edges = { };
        "Mod+Shift+F".fullscreen-window = { };
        "Mod+P".spawn = [ "wleave" ];
        "XF86AudioPlay".spawn-sh = "playerctl play-pause";
        "XF86AudioNext".spawn-sh = "playerctl next";
        "XF86AudioPrev".spawn-sh = "playerctl previous";
        "Super+W".toggle-window-floating = { };
      };
      input = {
        focus-follows-mouse = { };
        keyboard = {
          numlock = { };
        };
      };
      _children = [
        {
          output = {
            _args = [ "DP-1" ];
            mode = "2560x1440@200.000";
            scale = 1.0;
            position._props = {
              x = 0;
              y = 0;
            };
            hot-corners._children = [
              { off = { }; }
            ];
            focus-at-startup = { };
          };
        }
        {
          output = {
            _args = [ "HDMI-A-1" ];
            mode = "1360x768@60";
            scale = 1.0;
            position._props = {
              x = 2560;
              y = 672;
            };
            hot-corners._children = [
              { off = { }; }
            ];
          };
        }
        {
          window-rule = {
            match._props.app-id = "element-desktop|vesktop|com.github.th-ch.youtube-music";

            open-maximized = true;
            open-maximized-to-edges = true;
          };
        }
      ];

      spawn-at-startup = [
        "pear-desktop"
      ];

      spawn-sh-at-startup =
        ''
          wleave --service &
          until busctl --user status org.kde.StatusNotifierWatcher; do
            sleep 0.2
          done
          vesktop --start-minimized &
          blueman-applet &
          element-desktop --hidden &
        ''
      ;
    };
  };
}
