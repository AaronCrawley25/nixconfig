{ self, inputs, ... }: {
  flake.nixosModules.virtualisation = { pkgs, lib, ... }: {
    virtualisation.libvirtd = {
      enable = true;
      onBoot = "ignore";
    };

    programs.virt-manager.enable = true;

    networking.firewall.trustedInterfaces = [ "virbr0" ];
  };
}
