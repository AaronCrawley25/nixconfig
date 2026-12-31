{
  self,
  inputs,
  ...
}:
{
  flake.nixosModules.base =
    { pkgs, lib, ... }:
    let
      oopdate = pkgs.writeShellApplication {
        name = "oopdate";

        runtimeInputs = with pkgs; [
          gum
        ];

        text = builtins.readFile ./oopdate.sh;
      };
      nixos-needsreboot = inputs.nixos-needsreboot.packages.${pkgs.system}.default;
      trim-generations = pkgs.writeShellScriptBin "trim-generations" (
        builtins.readFile ./trim-generations.sh
      );
    in
    {
      environment.systemPackages = with pkgs; [
        lsof
        pciutils
        inetutils
        dnsutils
        file
        tree
        usbutils
        unzip
        ripgrep
        fzf
        htop
        btop
        nix-tree
        tldr
        jq

        oopdate
        trim-generations
        nixos-needsreboot
      ];

      home = {
        xdg.desktopEntries.oopdate = {
          name = "oopdate";
          exec = "${oopdate}/bin/oopdate";
          terminal = true;
          type = "Application";
          categories = [ "Utility" ];
          icon = "nix-snowflake";
        };
      };

      system.activationScripts.nixos-needsreboot = {
        supportsDryActivation = true;
        text = ''${lib.getExe nixos-needsreboot} "$systemConfig" || true'';
      };
    };
}
