# NixOS-only Nix configuration. The Mac gets the same settings through
# Determinate's nix-darwin module instead (nix.* is inert there because
# nix-darwin runs with nix.enable = false under Determinate Nix).
{ ... }:
{
  nix = {
    settings = import ./nix-settings.nix;

    gc = {
      options = "--delete-older-than 7d";
    };
  };
}
