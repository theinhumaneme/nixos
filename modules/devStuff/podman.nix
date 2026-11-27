{
  config,
  lib,
  pkgsUnstable,
  ...
}:
{
  options.dev.podman.enable = lib.mkEnableOption "Podman";

  config = lib.mkIf config.dev.podman.enable {
    home.packages = [
      pkgsUnstable.podman
      pkgsUnstable.podman-compose
    ];
  };
}
