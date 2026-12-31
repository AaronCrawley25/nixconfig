{ self, inputs, ... }:
{
  flake.nixosModules.niri = { pkgs, lib, ... }: {
    home.wayland.windowManager.niri.settings._children = [
      # match all windows
      {
        window-rule = {
          geometry-corner-radius = 6;
          clip-to-geometry = true;
          draw-border-with-background = false;
        };
      }

      # firefox pip floating
      {
        window-rule = {
          match._props = {
            app-id = "firefox$";
            title = "^Picture-in-Picture$";
          };
          open-floating = true;
          default-floating-position._props = {
            x = 16;
            y = 16;
            relative-to = "bottom-right";
          };
        };
      }

      # calculator floating
      {
        window-rule = {
          match._props.app-id = "org.gnome.Calculator$";
          open-floating = true;
          default-floating-position._props = {
            x = 16;
            y = 0;
            relative-to = "right";
          };
        };
      }

      # Background Workspace Windows
      {
        window-rule = {
          match._props.app-id = "^Spotify$";
          open-on-workspace = "background";
        };
      }
      {
        window-rule = {
          match._props.app-id = "^bitwarden$";
          open-on-workspace = "background";
        };
      }
      {
        window-rule = {
          match._props.app-id = "^discord$";
          open-on-workspace = "background";
        };
      }

      # KDE Connect Pointer
      {
        window-rule = {
          match._props.app-id = "org.kde.kdeconnect.daemon";
          open-floating = true;
          open-fullscreen = false;
          default-floating-position._props = {
            x = 0;
            y = 0;
            relative-to = "top-left";
          };
          default-column-width.proportion = 1.0;
          default-window-height.proportion = 1.0;
          tiled-state = true;
          focus-ring.off = { };
          border.off = { };

          shadow.off = { };
          draw-border-with-background = false;
          background-effect.blur = false;
        };
      }

      # wallpaper in overview backdrop
      {
        layer-rule = {
          match._props.namespace = "^noctalia-wallpaper";
          place-within-backdrop = true;
        };
      }
    ];
  };
}
