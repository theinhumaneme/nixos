{
  config,
  lib,
  pkgsUnstable,
  userName,
  ...
}:
{
  options.power.autoCpufreq.enable = lib.mkEnableOption "auto-cpufreq power management";

  config = lib.mkIf config.power.autoCpufreq.enable {

    users.users."${userName}" = {

      packages = with pkgsUnstable; [ auto-cpufreq ];
    };
    services.power-profiles-daemon.enable = lib.mkForce false;
    services.auto-cpufreq.enable = true;
    services.auto-cpufreq.settings = {
      charger = {
        governor = "performance";
        turbo = "always";
        platform_profile = "performance";
      };

      battery = {
        governor = "schedutil";
        turbo = "auto";
        platform_profile = "balanced";
      };
    };

  };
}
