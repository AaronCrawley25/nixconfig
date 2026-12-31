{ self, inputs, ... }:
{
  flake.nixosModules.niri = { pkgs, lib, ... }: {
    home = {
      wayland.windowManager.niri = {
        enable = true;

        # noctalia.kdl doesn't exist during build, don't check config
        checkConfig = false;

        settings = {
          input = {
            keyboard = {
              xkb.options = "caps:escape_shifted_capslock";
              numlock = { };
            };
            touchpad = {
              tap = { };
              natural-scroll = { };
            };
            mouse = { };
            trackpoint = { };
            warp-mouse-to-focus = { };
            focus-follows-mouse._props.max-scroll-amount = "0%";
          };

          cursor = {
            xcursor-theme = "Adwaita";
            xcursor-size = 26;
          };

          layout = {
            gaps = 8;
            background-color = "transparent";
            center-focused-column = "never";
            preset-column-widths._children = [
              { proportion = 0.25; }
              { proportion = 0.33333; }
              { proportion = 0.5; }
              { proportion = 0.66667; }
              { proportion = 0.75; }
            ];
            default-column-width.proportion = 1.0;
            focus-ring.off = { };
            border = {
              on = { };
              width = 3;
            };
            shadow = { };
          };

          overview.workspace-shadow.off = { };

          hotkey-overlay.skip-at-startup = { };

          prefer-no-csd = { };

          screenshot-path = "~/Pictures/Screenshots/Screenshot from %Y-%m-%d %H-%M-%S.png";

          animations = { };

          gestures.hot-corners.off = { };

          debug.honor-xdg-activation-with-invalid-serial = { };

          _children = [
            { workspace._args = [ "background" ]; }
            { spawn-at-startup._args = [ "spotify" ]; }
            { spawn-sh-at-startup._args = [ "niri msg action focus-workspace 2" ]; }
          ];
        };

        # appended after generated config
        extraConfig = ''
          include "noctalia.kdl"
        '';
      };

    };
  };
}
