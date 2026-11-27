# NixOS module (imported from hosts/<host>/devConfig-nixos.nix).
{
  config,
  lib,
  pkgsUnstable,
  userName,
  ...
}:
{
  options.dev.docker.enable = lib.mkEnableOption "Docker";

  config = lib.mkIf config.dev.docker.enable {
    virtualisation.docker.enable = true;
    users.users."${userName}" = {
      extraGroups = [ "docker" ];
      packages = [
        pkgsUnstable.docker-compose
        pkgsUnstable.docker-buildx
      ];
    };
  };
}
