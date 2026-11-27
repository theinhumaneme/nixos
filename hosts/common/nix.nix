# NixOS-only Nix configuration. The Mac gets the same settings through
# Determinate's nix-darwin module instead (nix.* is inert there because
# nix-darwin runs with nix.enable = false under Determinate Nix).
#
# Garbage collection is left to Determinate Nixd, which collects in the
# background based on free disk space; Determinate advises against adding
# nix.gc on top of it.
{ ... }:
{
  nix = {
    settings = import ./nix-settings.nix;

    # Deduplicate identical files in the store (weekly systemd timer).
    optimise.automatic = true;
  };
}
