{ self, inputs, ... }:
{
  flake.nixosModules.banshee =
    { pkgs, lib, ... }:
    {
      boot.kernelPackages = pkgs.linuxPackages_latest;

      services.k3s = {
        serverAddr = "https://10.9.8.81:6443";
        tokenFile = "/var/lib/rancher/k3s/token";
        extraFlags = [
          "--tls-san=10.9.8.80"
        ];
      };

      system.stateVersion = "26.05";
    };
}
