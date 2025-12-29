{ config, pkgs, ... }:

{
  # ═══════════════════════════════════════════════════════════════════════════
  # SYSTEM.NIX - Podstawowa konfiguracja systemu
  # ═══════════════════════════════════════════════════════════════════════════
  # Bootloader, kernel, użytkownicy, lokalizacja, optymalizacje systemowe.
  # Podstawowy fundament dla całego systemu NixOS.
  # ═══════════════════════════════════════════════════════════════════════════

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ PAKIETY UNFREE                                                      │
  # └─────────────────────────────────────────────────────────────────────┘
  # Pozwala na instalację pakietów non-free (Steam, Discord, Chrome, etc)
  
  nixpkgs.config.allowUnfree = true;

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ BOOTLOADER                                                          │
  # └─────────────────────────────────────────────────────────────────────┘
  
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ KERNEL - Linux Zen                                                  │
  # └─────────────────────────────────────────────────────────────────────┘
  # Zen kernel: optymalizowany pod desktop/gaming (niższe latencje)
  
  boot.kernelPackages = pkgs.linuxPackages_zen;
  
  # Parametry kernel dla AMD GPU i CPU
  boot.kernelParams = [
    "amdgpu.ppfeaturemask=0xffffffff"   # Odblokowuje wszystkie funkcje AMD GPU
    "amd_pstate=active"                 # Nowoczesny driver zarządzania energią AMD
  ];
  
  # Moduły kernel
  boot.kernelModules = [ "msr" ];           # Model-Specific Registers (TDP control)
  boot.initrd.kernelModules = [ "amdgpu" ]; # AMD GPU w initramfs (wczesny start)

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ ZARZĄDZANIE ENERGIĄ CPU                                             │
  # └─────────────────────────────────────────────────────────────────────┘
  
  powerManagement = {
    enable = true;
    cpuFreqGovernor = "schedutil";  # Balans wydajność/oszczędzanie
  };

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ OPTYMALIZACJE SYSTEMOWE                                             │
  # └─────────────────────────────────────────────────────────────────────┘
  
  boot.kernel.sysctl = {
    # Gaming optimizations
    "vm.swappiness" = 10;             # Rzadziej używaj swap (więcej w RAM)
    "vm.vfs_cache_pressure" = 50;     # Trzymaj więcej cache'u w pamięci
  };

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ STREFA CZASOWA I LOKALIZACJA                                        │
  # └─────────────────────────────────────────────────────────────────────┘
  
  time.timeZone = "Europe/Warsaw";
  i18n.defaultLocale = "pl_PL.UTF-8";
  
  console = {
    font = "Lat2-Terminus16";
    keyMap = "pl";
  };

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ UŻYTKOWNIK                                                          │
  # └─────────────────────────────────────────────────────────────────────┘
  
  users.users.draxmen = {
    isNormalUser = true;
    description = "Draxmen";
    extraGroups = [ 
      "networkmanager"    # Zarządzanie siecią
      "wheel"             # Sudo privileges
      "video"             # Dostęp do GPU/brightness
      "audio"             # Dostęp do urządzeń audio
      "input"             # Dostęp do kontrolerów (Legion Go)
      "i2c"               # DDC/CI kontrola zewnętrznych monitorów (ddcutil)
    ];
  };

services.openssh = {
  enable = true;
  settings = {
    PermitRootLogin = "no";           # Bezpieczeństwo - brak root login
    PasswordAuthentication = true;    # Logowanie hasłem
  };
};

networking.firewall.allowedTCPPorts = [ 22 ];  # Port SSH

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ ZRAM SWAP - Kompresowany RAM                                        │
  # └─────────────────────────────────────────────────────────────────────┘
  # Dodaje ~8GB wirtualnego RAM bez użycia dysku (kompresja w locie)
  # Idealne dla handhelda - brak wear na SSD
  
  zramSwap = {
    enable = true;
    algorithm = "zstd";       # Szybka kompresja
    memoryPercent = 50;       # 50% z 16GB = 8GB zram
  };

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ EARLYOOM - Out Of Memory Killer                                     │
  # └─────────────────────────────────────────────────────────────────────┘
  # Zabija procesy gdy kończy się RAM zamiast zamrażać cały system
  # Szczególnie ważne podczas gaming (memory leaks w grach)
  
  services.earlyoom = {
    enable = true;
    freeMemThreshold = 5;     # Reakcja gdy <5% wolnego RAM
    freeSwapThreshold = 5;    # Reakcja gdy <5% wolnego SWAP/ZRAM
  };

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ NIX - USTAWIENIA                                                    │
  # └─────────────────────────────────────────────────────────────────────┘
  
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];  # Nowoczesne Nix
    auto-optimise-store = true;                          # Deduplikacja /nix/store
  };

  # Automatyczne czyszczenie starych generacji (oszczędność miejsca)
  nix.gc = {
    automatic = true;
    dates = "weekly";                   # Co tydzień
    options = "--delete-older-than 7d"; # Usuń starsze niż 7 dni
  };
}
