# Nix settings shared by every host. This is a plain attribute set, not a
# module, so each platform can feed it to the right place:
#   - NixOS:  nix.settings (see ./nix.nix); the Determinate NixOS module
#             writes it to /etc/nix/nix.custom.conf.
#   - macOS:  determinate-nix.customSettings (see hosts/MacBookPro14), as
#             extra-* keys so Determinate's own defaults are kept.
{
  substituters = [
    "https://cache.nixos.org/"
    "https://install.determinate.systems"
  ];
  trusted-public-keys = [
    "hydra.nixos.org-1:CNHJZBh9K4tP3EKF6FkkgeVYsS3ohTl+oS0Qa8bezVs="
    "cache.flakehub.com-3:hJuILl5sVK4iKm86JzgdXW12Y2Hwd5G07qKtHTOcDCM="
  ];
  experimental-features = [
    "nix-command"
    "flakes"
  ];
}
