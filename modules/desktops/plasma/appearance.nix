{ self, inputs, ... }: {
  flake.nixosModules.plasma =
    { pkgs, lib, ... }:
    let
      plastik = pkgs.stdenvNoCC.mkDerivation {
        pname = "plastik-kde3-theme";
        version = "2023.03.07";

        src = pkgs.fetchFromGitHub {
          owner = "poudink";
          repo = "Plastik";
          rev = "be70ff0ea231925356a7049a630321a7352a2ee2";
          hash = "sha256-LcyZ40YXVohzz9kn21bweb0ZavV+Fbg/mI8857v400k=";
        };

        dontBuild = true;
        dontFixup = true;

        installPhase = ''
          runHook preInstall

          mkdir -p $out/share/{icons,plasma,color-schemes}
          cp -r color-schemes icons plasma $out/share

          runHook postInstall
        '';
      };
      icy-mist = pkgs.stdenvNoCC.mkDerivation {
        pname = "icy-mist-icon-theme";
        version = "2023.05.01";

        src = pkgs.fetchFromGitHub {
          owner = "SethStormR";
          repo = "Icy-Mist";
          rev = "df5b3ebf2d2339578651bf5ef5e1eadbea4f5470";
          hash = "sha256-uMSAdp9jQTxDcygGovwFjV2EEoMjyoRSQaa9xpqbtxQ=";
        };

        dontBuild = true;
        dontFixup = true;

        installPhase = ''
          runHook preInstall

          mkdir -p theme $out/share/icons
          tar -xf "Icy Mist -Blue.tar.xz" -C theme
          cp -r "theme/Icy Mist -Blue" $out/share/icons/icy-mist

          LC_ALL=C find $out/share/icons/icy-mist -mindepth 1 -depth -name '*[!!-~]*' -print -exec rm -rf {} +

          # Copy some icons to cover KDE icons
          cp $out/share/icons/icy-mist/apps/scalable/dde-file-manager.svg $out/share/icons/icy-mist/apps/scalable/org.kde.dolphin.svg

          runHook postInstall
        '';
      };
      shin-go = pkgs.stdenvNoCC.mkDerivation {
        pname = "A-OTF Shin Go Pro Font";
        version = "1.0";

        src = ./font;

        dontBuild = true;

        installPhase = ''
          runHook preInstall

          find . -type f -iname '*.otf' \
            -exec install -Dm444 -t $out/share/fonts/opentype {} +

          runHook postInstall
        '';
      };
      wii-cursor = pkgs.stdenvNoCC.mkDerivation {
        pname = "wii-cursor";
        version = "2026.7.11";

        src = pkgs.fetchFromGitHub {
          owner = "Pigamer37";
          repo = "Wii-Cursors";
          rev = "9c480dcc578c6d179ec9954bda4e9b0b42911690";
          hash = "sha256-9JSxbfkeWQEYiPvKVxCt/lSXm3AOzcG4nLFNvBUJPDU=";
        };

        dontBuild = true;
        dontFixup = true;

        installPhase = ''
          runHook preInstall

          mkdir -p $out/share/icons/
          cp -r Linux/Wii $out/share/icons/

          runHook postInstall
        '';
      };
      deepin-icons = pkgs.stdenvNoCC.mkDerivation {
        pname = "deepin-bloom-icon-theme";
        version = "2026.12.10";

        src = pkgs.fetchFromGitHub {
          owner = "linuxdeepin";
          repo = "deepin-icon-theme";
          rev = "6a7e74e0464feee41a6b56f02c58268406fb4f54";
          hash = "sha256-rbTHYrl4CVUUJdby8WBl6Xmsp3UvJn4znNtidsyGBfY=";
        };

        dontBuild = true;
        dontFixup = true;

        installPhase = ''
          runHook preInstall

          mkdir -p $out/share/icons
          cp -r bloom bloom-dark bloom-classic bloom-classic-dark $out/share/icons/

          runHook postInstall
        '';
      };
    in
    {
      environment.systemPackages = [
        plastik
        icy-mist
        wii-cursor
        deepin-icons
        pkgs.adwaita-icon-theme
        pkgs.papirus-icon-theme
      ];

      fonts.packages = [
        shin-go
      ];

      home.programs.plasma = {
        workspace = {
          theme = "breeze-light";
          colorScheme = "Plastik";
          iconTheme = "icy-mist";
          cursor.theme = "Wii";
          windowDecorations = {
            library = "org.kde.kwin.aurorae";
            theme = "kwin4_decoration_qml_plastik";
          };
        };

        fonts = {
          general = {
            family = "A-OTF Shin Go Pro";
            pointSize = 9;
          };
          fixedWidth = {
            family = "CaskaydiaCove NFM";
            pointSize = 10;
          };
          small = {
            family = "A-OTF Shin Go Pro";
            pointSize = 8;
          };
          toolbar = {
            family = "A-OTF Shin Go Pro";
            pointSize = 9;
          };
          menu = {
            family = "A-OTF Shin Go Pro";
            pointSize = 9;
          };
          windowTitle = {
            family = "A-OTF Shin Go Pro";
            pointSize = 9;
          };
        };
      };
    };
}
