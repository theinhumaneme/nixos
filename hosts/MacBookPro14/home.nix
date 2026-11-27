{ lib, pkgsUnstable, ... }:
{
  # Mac-only packages, migrated from Homebrew
  home.packages = with pkgsUnstable; [
    bitwarden-desktop
    ghostty-bin
    localsend
    vlc-bin
    zoom-us
    github-release
    fnm
  ];

  # fnm manages Node versions; switches automatically on cd using .nvmrc or .node-version.
  programs.zsh.initContent = ''
    eval "$(${lib.getExe pkgsUnstable.fnm} env --use-on-cd --shell zsh)"
  '';
}
