{ pkgsUnstable, ... }:
{
  # Mac-only packages, migrated from Homebrew
  home.packages = with pkgsUnstable; [
    bitwarden-desktop
    ghostty-bin
    localsend
    vlc-bin
    zoom-us
    github-release
  ];
}
