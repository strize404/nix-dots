{ config, pkgs, ... }:

{
  #Zram
  zramSwap = {
    enable = true;
    priority = 100;
    algorithm = "lz4";
    memoryPercent = 50;
  };

  boot.kernel.sysctl."vm.swappiness" = 160;

  #controls fan to keep temp low
  services.mbpfan.enable = true;
  services.mbpfan.aggressive = true;

  #increase battery life i think
  services = {
    power-profiles-daemon.enable = false;
    thermald.enable = true;
    upower.enable = true;
  };

  powerManagement.powertop.enable = true;

  services.tlp = {
    enable = true;
    settings = {
      # CPU
      CPU_SCALING_GOVERNOR_ON_AC = "performance"; 
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

      CPU_ENERGY_PERF_POLICY_ON_AC = "performance";
      CPU_ENERGY_PERF_POLICY_ON_BAT = "power";

      # PCIe
      PCIE_ASPM_ON_BAT = "powersave";

      RUNTIME_PM_ON_BAT = "auto";

    };
  };
}
