{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.dev.nodejs.enable = lib.mkEnableOption "Node.js";

  config = lib.mkIf config.dev.nodejs.enable {
    home.packages = [ pkgs.nodejs_22 ];
  };
}
