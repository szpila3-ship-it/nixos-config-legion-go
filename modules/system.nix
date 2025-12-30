{ pkgs, lib, ... }:

{
  nixpkgs.config = {
    allowUnfree = true;
    permittedInsecurePackages = [
      "qbittorrent-4.6.4"
    ];
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Bootloader (UEFI)
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Kernel – Legion Go
  boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_zen;

  boot.kernelParams = [
    "amd_pstate=active"
    "amdgpu.ppfeaturemask=0xffffffff"
    "mem_sleep_default=s2idle"
  ];

  services.fstrim.enable = true;

  users.mutableUsers = true;

  # Power management
  services.tlp.enable = lib.mkDefault true;
  services.power-profiles-daemon.enable = lib.mkForce false;

  # Firmware / Bluetooth
  hardware.enableRedistributableFirmware = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  services.blueman.enable = true;

  systemd.defaultUnit = "graphical.target";

  # === SYSTEM / LOCALE ===
  networking.hostName = "legion-go";
  time.timeZone = "Europe/Warsaw";

  i18n.defaultLocale = "pl_PL.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "pl_PL.UTF-8";
    LC_IDENTIFICATION = "pl_PL.UTF-8";
    LC_MEASUREMENT = "pl_PL.UTF-8";
    LC_MONETARY = "pl_PL.UTF-8";
    LC_NAME = "pl_PL.UTF-8";
    LC_NUMERIC = "pl_PL.UTF-8";
    LC_PAPER = "pl_PL.UTF-8";
    LC_TELEPHONE = "pl_PL.UTF-8";
    LC_TIME = "pl_PL.UTF-8";
  };

  services.xserver.xkb = {
    layout = "pl";
    variant = "";
  };

  programs.firefox.enable = true;
  nix.package = pkgs.nixVersions.nix_2_18;

  # === USER ===
  users.users.draxmen = {
    isNormalUser = true;
    description = "draxmen";
    extraGroups = [
      "wheel"
      "networkmanager"
      "audio"
      "video"
      "input"
      "lp"
    ];
  };

  # === PROFILES ===
  myProfiles.handheld.enable = false;

  # === PROFILE SWITCH SERVICES ===
  systemd.services.set-profile-docked = {
    description = "Switch NixOS profile to DOCKED";
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "/bin/sh -c 'echo docked > /run/nixos-profile-mode'";
    };
  };

  systemd.services.set-profile-handheld = {
    description = "Switch NixOS profile to HANDHELD";
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "/bin/sh -c 'echo handheld > /run/nixos-profile-mode'";
    };
  };

  systemd.services.profile-default-handheld = {
    description = "Default NixOS profile: handheld";
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "/bin/sh -c 'echo handheld > /run/nixos-profile-mode'";
    };
  };
}
