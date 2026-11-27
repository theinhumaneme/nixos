{
  config,
  lib,
  pkgs,
  pkgsUnstable,
  ...
}:
{
  options.dev.r.enable = lib.mkEnableOption "R and RStudio";

  config = lib.mkIf config.dev.r.enable {
    home.packages = [
      pkgs.R
      pkgsUnstable.rstudio
    ];
  };
}
