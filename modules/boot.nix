{ pkgs, lib, ... }:

{
  boot.loader = {
    # WYMUSZAMY wyłączenie GRUB
    grub.enable = lib.mkForce false;

    efi = {
      canTouchEfiVariables = true;
      efiSysMountPoint = "/boot";
    };

    systemd-boot.enable = false;

    refind = {
      enable = true;
      extraConfig = ''
        timeout 10
        use_graphics_for linux
        resolution 1920 1200
        scanfor manual,external,internal
        mouse_size 2
        use_nvram false
        dont_scan_files shim.efi,shim-signed.efi,MokManager.efi
        default_selection +
      '';
    };
  };

  boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_zen;

  boot.kernelParams = [
    "amd_pstate=active"
    "amdgpu.ppfeaturemask=0xffffffff"
    "mem_sleep_default=s2idle"
  ];

  services.fstrim.enable = true;
}
