{
  config,
  lib,
  pkgsUnstable,
  ...
}:
{
  options.dev.tools.enable = lib.mkEnableOption "everyday dev tools";

  config = lib.mkIf config.dev.tools.enable {
    home.packages = with pkgsUnstable; [
      gemini-cli
      git
      lazygit
      ripgrep
      tmux
      hugo
      stow
      tree
    ];
  };
}
