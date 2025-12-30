{ config, lib, pkgs, ... }:

{
  nixpkgs.config = {
    allowUnfree = true;
    permittedInsecurePackages = [
      "qbittorrent-4.6.4"
    ];
  };

  # Flakes support
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Bootloader (UEFI)
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Kernel – Legion Go
  boot.kernelPackages = pkgs.linuxPackages_zen;

  boot.kernelParams = [
    "amd_pstate=active"
    "amdgpu.ppfeaturemask=0xffffffff"
    "mem_sleep_default=s2idle"
  ];

  services.fstrim.enable = true;

  # Users
  users.mutableUsers = true;

  # Power management
  services.tlp = {
    enable = lib.mkDefault true;
    settings = {
      CPU_SCALING_GOVERNOR_ON_BAT = "schedutil";
      CPU_ENERGY_PERF_POLICY_ON_BAT = "balance_power";
    };
  };

  # CRITICAL for Legion Go (MediaTek MT7922)
  hardware.enableRedistributableFirmware = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  services.blueman.enable = true;

  systemd.defaultUnit = "graphical.target";
  services.power-profiles-daemon.enable = lib.mkForce false;
}
