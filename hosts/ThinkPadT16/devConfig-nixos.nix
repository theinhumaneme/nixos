{
  imports = [
    ../../modules/auto-cpufreq.nix
    ../../modules/devStuff/docker.nix
    ../../modules/tlp.nix
  ];

  dev.docker.enable = true;

  power = {
    autoCpufreq.enable = false;
    tlp.enable = false;
  };
}
