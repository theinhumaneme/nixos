{
  config,
  pkgs,
  lib,
  pkgsUnstable,
  pkgsStable,
  ...
}:
{
  imports = [ ./homebrew.nix ];

  # Nix settings shared with the NixOS hosts. Under Determinate Nix, nix-darwin
  # runs with nix.enable = false, so nix.settings would be ignored here; they go
  # through Determinate's module instead. Each key is written as extra-<key> so
  # it adds to Determinate's defaults (e.g. the cache.nixos.org signing key)
  # rather than replacing them.
  determinateNix.customSettings = lib.mapAttrs' (
    name: value: lib.nameValuePair "extra-${name}" value
  ) (import ../common/nix-settings.nix);

  environment.systemPackages = with pkgsUnstable; [
    dust
    watch
    texliveFull
    lulu
    mos
  ];

  nixpkgs.hostPlatform = "aarch64-darwin";
  nixpkgs.config.allowUnfree = true;

  # zsh is already the macOS login shell; this manages /etc/zshrc so Nix paths load
  programs.zsh.enable = true;

  security.pam.services.sudo_local.touchIdAuth = true;

  users.users.kalyanmudumby = {
    home = "/Users/kalyanmudumby";
  };

  # Setup home-manager
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    # Move pre-existing dotfiles (e.g. ~/.zshrc) aside as *.hm-backup instead of failing
    backupFileExtension = "hm-backup";
    extraSpecialArgs = {
      inherit pkgsUnstable;
      inherit pkgsStable;
    };
    users.kalyanmudumby = {
      imports = [
        ./devConfig-hm.nix
        ../common/zsh.nix
        ../../user/user-apps-hm.nix
      ];
      home.packages = [ pkgs.nerd-fonts.caskaydia-mono ];
      home.username = "kalyanmudumby";
      home.homeDirectory = "/Users/kalyanmudumby";
      home.stateVersion = "25.11";
    };
  };

  # Used for backwards compatibility, please read the changelog before changing.
  # $ darwin-rebuild changelog
  system.stateVersion = 4;
}
