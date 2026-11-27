{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.dev.java.enable = lib.mkEnableOption "Java tooling";

  config = lib.mkIf config.dev.java.enable {
    programs.java = {
      enable = true;
      package = pkgs.jdk25;
    };
    home.packages = [ pkgs.maven ];
  };
}
