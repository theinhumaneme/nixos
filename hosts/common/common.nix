{
  config,
  pkgs,
  lib,
  userName,
  hostName,
  pkgsUnstable,
  pkgsStable,
  ...
}:
{
  imports = [
    ./host-spec.nix
    ../../modules/bluetooth.nix
    ../../modules/sysctl-config.nix
    ./nix.nix
    ./steam.nix
    ../../user/desktop-apps.nix
    ../../user/user-apps.nix
    ./../../user/user.nix
    ../../modules/browser.nix

  ];

  nixpkgs.config.allowUnfree = true;

  hostSpec = {
    useSpecializations = false;
    defaultDesktop = "gnome";
  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "hm-backup";
    extraSpecialArgs = { inherit pkgsUnstable pkgsStable; };
    users.${userName}.imports = [
      ./zsh.nix
      ../../user/user-apps-hm.nix
    ];
  };

  # Lets uv-managed Pythons and prebuilt wheels run on NixOS; only needed with Python tooling.
  programs.nix-ld.enable = config.home-manager.users.${userName}.dev.python.enable;

  networking.hostName = hostName;
  time.timeZone = "America/New_York";

  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.kernelParams = [
    "amd_pstate=guided"
    "nowatchdog"
    "quiet"
    "splash"
  ];

  services.displayManager.autoLogin.enable = false;
  services.displayManager.autoLogin.user = userName;

  # Workaround for GNOME autologin: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-945091229
  systemd.services = {
    "autovt@tty1".enable = false;
    "getty@tty1".enable = false;
    NetworkManager-wait-online.enable = false;
  };

  services.printing.enable = false;

  # Select internationalisation properties.
  i18n = {
    defaultLocale = "en_US.UTF-8";

    extraLocaleSettings = {
      LC_ADDRESS = "en_US.UTF-8";
      LC_IDENTIFICATION = "en_US.UTF-8";
      LC_MEASUREMENT = "en_US.UTF-8";
      LC_MONETARY = "en_US.UTF-8";
      LC_NAME = "en_US.UTF-8";
      LC_NUMERIC = "en_US.UTF-8";
      LC_PAPER = "en_US.UTF-8";
      LC_TELEPHONE = "en_US.UTF-8";
      LC_TIME = "en_US.UTF-8";
    };
  };
  # Bootloader and Kernel
  boot = {
    loader = {
      timeout = 5;
      systemd-boot = {
        enable = true;
        configurationLimit = 14;
      };
      efi.canTouchEfiVariables = true;
    };
  };

  # Networking
  networking = {
    enableIPv6 = false;
    nameservers = [
      "1.0.0.1"
      "1.1.1.1"
      "2606:4700:4700::1001"
      "2606:4700:4700::1111"
    ];
    firewall = {
      enable = true;
      checkReversePath = false;
    };
    networkmanager = {
      enable = true;
      # dns = "systemd-resolved";
      plugins = [
        pkgs.networkmanager-iodine
        pkgs.networkmanager-l2tp
        pkgs.networkmanager-openconnect
        pkgs.networkmanager-openvpn
        pkgs.networkmanager-strongswan
      ];
    };
  };

  # Services

  services = {
    scx-loader = {
      enable = lib.mkDefault true;
      schedsPackages = lib.mkDefault [ pkgs.scx.full ];
      config = {
        default_sched = lib.mkDefault "scx_lavd";
        default_mode = lib.mkDefault "Auto";
        scheds.scx_lavd.auto_mode = lib.mkDefault [ "--autopower" ];
      };
    };
    pulseaudio.enable = false;

    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      # If you want to use JACK applications, uncomment this
      #jack.enable = true;

      # use the example session manager (no others are packaged yet so this is enabled by default,
      # no need to redefine it in your config for now)
      #media-session.enable = true;
    };
    fwupd.enable = false;
    upower.enable = true;
  };

  # zsh as the login shell (per-user config lives in ./zsh.nix via home-manager)
  programs.zsh.enable = true;
  # Expose zsh completions shipped by system packages
  environment.pathsToLink = [ "/share/zsh" ];

  zramSwap = {
    enable = true;
  };
  systemd = {
    network = {
      wait-online.enable = true;
    };
  };

  hardware.graphics.enable = true;

  # Enable sound with pipewire.
  security.rtkit.enable = true;

  environment.systemPackages = with pkgs; [
    busybox
    fwupd
    lm_sensors
    mesa-demos
    pciutils
    smartmontools
    usbutils
    vulkan-tools
  ];

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05"; # Did you read the comment?

}
