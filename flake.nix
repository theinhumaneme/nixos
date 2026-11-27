{
  description = "Kalyan's Minimal Flake";

  inputs = {

    # Stable Channel
    nixpkgs.url = "github:NixOS/nixpkgs/release-26.05";
    nixpkgsStable.url = "github:NixOS/nixpkgs/release-26.05";
    nixpkgsUnstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    # Additonal Flake Config
    #
    # Home Manager
    # For Home Configurations
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgsStable";
    };

    #
    # Zen Browser Flake
    # URL - https://github.com/0xc000022070/zen-browser-flake
    # For Zen Browser
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      # IMPORTANT: we're using "libgbm" and is only available in unstable so ensure
      # to have it up-to-date or simply don't specify the nixpkgs input
      inputs.nixpkgs.follows = "nixpkgsUnstable";
      inputs.home-manager.follows = "home-manager";
    };

    #
    # Determinate Nix Flake
    # URL - https://docs.determinate.systems/
    # For Determinate Nix
    # Faster Parallel Execution
    # Lazy Tree Evalution
    determinate = {
      url = "https://flakehub.com/f/DeterminateSystems/determinate/*";
      # Follow the Stable Channel
      inputs.nixpkgs.follows = "nixpkgs";
    };

    #
    # Nix Darwin
    # URL - https://github.com/LnL7/nix-darwin
    # For MacOS Configuration
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    #
    # nix-homebrew: installs and pins Homebrew itself on the Mac
    nix-homebrew.url = "github:zhaofengli/nix-homebrew";
  };
  outputs =
    {
      self,
      nixpkgs,
      nixpkgsStable,
      nixpkgsUnstable,
      home-manager,
      zen-browser,
      determinate,
      nix-darwin,
      ...
    }@inputs:
    let
      lib = nixpkgs.lib;
      pkgsUnstableFor =
        system:
        import nixpkgsUnstable {
          inherit system;
          config = {
            allowUnfree = true;
          };
        };
      pkgsStableFor =
        system:
        import nixpkgsStable {
          inherit system;
          config = {
            allowUnfree = true;
          };
        };
      mkNixosHost =
        hostName:
        lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = {
            userName = "kalyanm";
            inherit hostName;
            hostMachine = hostName;
            pkgsUnstable = pkgsUnstableFor "x86_64-linux";
            pkgsStable = pkgsStableFor "x86_64-linux";
            inherit self;
            inherit zen-browser;
            inherit inputs;
          };
          modules = [
            ./hosts/common/common.nix
            ./hosts/${hostName}/${hostName}.nix
            home-manager.nixosModules.home-manager
            determinate.nixosModules.default
          ];
        };
    in
    {
      formatter = lib.genAttrs [ "x86_64-linux" "aarch64-darwin" ] (
        system: nixpkgs.legacyPackages.${system}.nixfmt-tree
      );

      nixosConfigurations = {
        ThinkPadT16 = mkNixosHost "ThinkPadT16";
        SER7 = mkNixosHost "SER7";
      };

      darwinConfigurations = {
        MacBookPro14 = nix-darwin.lib.darwinSystem {
          system = "aarch64-darwin";
          specialArgs = {
            userName = "kalyanmudumby";
            hostName = "MacBookPro14";
            hostMachine = "MacBookPro14";
            pkgsUnstable = pkgsUnstableFor "aarch64-darwin";
            pkgsStable = pkgsStableFor "aarch64-darwin";
            inherit self;
            inherit zen-browser;
            inherit inputs;
          };
          modules = [
            (
              { ... }:
              {
                # Let Determinate Nix handle Nix configuration
                nix.enable = false;
              }
            )
            ./hosts/MacBookPro14/MacBookPro14.nix
            home-manager.darwinModules.home-manager
            # Determinate's nix-darwin module: writes determinate-nix.customSettings
            # to /etc/nix/nix.custom.conf, the file Determinate Nix reads for user settings
            determinate.darwinModules.default
            inputs.nix-homebrew.darwinModules.nix-homebrew
          ];
        };
      };
    };
}
