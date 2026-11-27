{
  config,
  pkgs,
  lib,
  pkgsUnstable,
  pkgsStable,
  ...
}:
{
  imports = [
    ../common/nix.nix
  ];

  environment.systemPackages = with pkgs; [ ];

  nixpkgs.hostPlatform = "aarch64-darwin";

  # zsh is already the macOS login shell; this manages /etc/zshrc so Nix paths load
  programs.zsh.enable = true;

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
