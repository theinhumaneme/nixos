{
  config,
  lib,
  pkgs,
  pkgsUnstable,
  ...
}:
{
  options.dev.vscode.enable = lib.mkEnableOption "Visual Studio Code";

  config = lib.mkIf config.dev.vscode.enable {
    programs.vscode = {
      enable = true;
      package = if pkgs.stdenv.hostPlatform.isDarwin then pkgsUnstable.vscode else pkgsUnstable.vscode-fhs;
    };
    home.packages = [
      pkgs.nixfmt
      pkgs.kdlfmt
    ];
  };
}
