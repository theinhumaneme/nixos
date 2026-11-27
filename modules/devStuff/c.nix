{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.dev.c.enable = lib.mkEnableOption "C/C++ tooling";

  config = lib.mkIf config.dev.c.enable {
    home.packages = [
      pkgs.clang
      pkgs.cmake
      pkgs.gnumake
      pkgs.ninja
    ];
  };
}
