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
    in
    {
      environment.systemPackages = [
        plastik
        icy-mist
      ];

      fonts.packages = [
        shin-go
      ];

      home.programs.plasma = {
        workspace = {
          lookAndFeel = "org.kde.breezedark.desktop";
        };

        fonts = {
          general = {
            family = "CaskaydiaCove NF";
            pointSize = 10;
          };
          fixedWidth = {
            family = "CaskaydiaCove NFM";
            pointSize = 10;
          };
          small = {
            family = "CaskaydiaCove NF";
            pointSize = 8;
          };
          toolbar = {
            family = "CaskaydiaCove NF";
            pointSize = 10;
          };
          menu = {
            family = "CaskaydiaCove NF";
            pointSize = 10;
          };
          windowTitle = {
            family = "CaskaydiaCove NF";
            pointSize = 10;
          };
        };
      };
    };
}
