{
  config,
  userName,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix
    ./devConfig-nixos.nix
  ];

  home-manager.users.${userName}.imports = [ ./devConfig-hm.nix ];

  # External display backlight control
  boot.extraModulePackages = [ config.boot.kernelPackages.ddcci-driver ];
  boot.kernelModules = [
    "i2c-dev"
    "ddcci_backlight"
  ];
  services.udev.extraRules = ''
    KERNEL=="i2c-[0-9]*", GROUP="i2c", MODE="0660"
  '';
  users.users.${userName}.extraGroups = [ "i2c" ];

  services.fprintd.enable = false;
}
