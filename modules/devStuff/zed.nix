{
  config,
  lib,
  pkgs,
  pkgsUnstable,
  ...
}:
{
  options.dev.zed.enable = lib.mkEnableOption "Zed editor";

  config = lib.mkIf config.dev.zed.enable {
    programs.zed-editor = {
      enable = true;
      package = if pkgs.stdenv.hostPlatform.isDarwin then pkgsUnstable.zed-editor else pkgsUnstable.zed-editor-fhs;
    };
    home.packages = [
      pkgs.nixfmt
      pkgs.kdlfmt
      pkgs.prettier
    ];
  };
}
