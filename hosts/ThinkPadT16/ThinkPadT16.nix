{ userName, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./devConfig-nixos.nix
  ];

  home-manager.users.${userName}.imports = [ ./devConfig-hm.nix ];

  boot.kernelParams = [
    "amdgpu.abmlevel=0"
    "rcutree.enable_rcu_lazy=1"
  ];

  services.fprintd.enable = true;
}
