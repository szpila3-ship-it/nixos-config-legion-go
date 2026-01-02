{ config, pkgs, ... }:

{
  boot = {
    # Latest kernel dla najlepszego wsparcia AMD Ryzen Z1
    kernelPackages = pkgs.linuxPackages_latest;
    
    # Kernel parameters dla Legion Go
    kernelParams = [
      "quiet"
      "splash"
      "amd_pstate=active"           # AMD P-State driver
      "amdgpu.dcdebugmask=0x10"     # VRR support
    ];
    
    kernelModules = [ "amdgpu" "kvm-amd" ];
    initrd.kernelModules = [ "amdgpu" ];
  };
}
