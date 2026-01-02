{ config, pkgs, ... }:

{
  # CPU Governor
  powerManagement.cpuFreqGovernor = "schedutil";
  
  # TDP Control (TODO: RyzenAdj integration)
  # environment.systemPackages = with pkgs; [
  #   ryzenadj
  # ];
  
  # Kernel parameters dla performance
  boot.kernel.sysctl = {
    "vm.swappiness" = 10;
    "vm.vfs_cache_pressure" = 50;
  };
}
