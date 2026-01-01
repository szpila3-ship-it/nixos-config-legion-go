{ pkgs, lib, ... }:

{
  nixpkgs.config = {
    allowUnfree = true;
    permittedInsecurePackages = [
      "qbittorrent-4.6.4"
    ];
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # === BOOT ===
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_zen;
  boot.kernelParams = [
    "amd_pstate=active"
    "amdgpu.ppfeaturemask=0xffffffff"
    "mem_sleep_default=s2idle"
  ];

  services.fstrim.enable = true;

  # === POWER ===
  services.tlp.enable = lib.mkDefault true;
  services.power-profiles-daemon.enable = lib.mkForce false;


   # === FIRMWARE / BLUETOOTH ===
  hardware.enableRedistributableFirmware = true;  # ← TYLKO RAZ!

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  services.blueman.enable = true;

  # === AUDIO - PIPEWIRE ===
  security.rtkit.enable = true;  # ← DODAJ TYLKO TO

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
    wireplumber.enable = true;
  };

  # Wyłącz PulseAudio (Pipewire go zastępuje)
  hardware.pulseaudio.enable = false;

  # === LOCALE ===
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

  services.xserver.xkb.layout = "pl";

  systemd.defaultUnit = "graphical.target";

  # === NETWORK / POWER TUNING ===
  systemd.services.NetworkManager-wait-online.enable = false;

  # Plasma WYMAGA upower → zostawiamy default
  services.upower.enable = lib.mkDefault true;

  # === POLKIT (NetworkManager bez promptów) ===
  security.polkit.enable = true;

  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if (action.id.indexOf("org.freedesktop.NetworkManager") == 0 &&
          subject.isInGroup("networkmanager")) {
        return polkit.Result.YES;
      }
    });
  '';

  # === KDE WALLET (SILENT, BEZ OKIENEK) ===
  security.pam.services.login.kwallet.enable = true;
  security.pam.services.sddm.kwallet.enable = true;

  # UWAGA:
  # NIE ustawiamy:
  # KDE_WALLET_DISABLE
  # KDE_NO_WALLET
  # NIE włączamy gnome-keyring

  # === USERS ===
  users.mutableUsers = true;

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

  # === LOG LIMITS ===
  services.journald.extraConfig = ''
    SystemMaxUse=200M
    RuntimeMaxUse=100M
    MaxRetentionSec=7day
  '';
}
