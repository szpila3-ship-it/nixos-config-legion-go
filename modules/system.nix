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
  hardware.enableRedistributableFirmware = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  services.blueman.enable = true;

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

  services.xserver.xkb = {
    layout = "pl";
    variant = "";
  };

  systemd.defaultUnit = "graphical.target";

  # === PERFORMANCE / BOOT SPEED ===
  systemd.services.NetworkManager-wait-online.enable = false;
  services.upower.enable = lib.mkForce false;

  # === NETWORKING (NO WALLET, SYSTEM STORAGE) ===

  security.polkit.enable = true;
  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if (action.id.indexOf("org.freedesktop.NetworkManager") == 0 &&
          subject.isInGroup("networkmanager")) {
        return polkit.Result.YES;
      }
    });
  '';

  # === USER ===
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

# === BASH - ładowanie kluczy API z pliku ===
  programs.bash = {
    interactiveShellInit = ''
      # Load OpenAI API key if exists
      if [ -f ~/.config/secrets/openai-key ]; then
        export $(cat ~/.config/secrets/openai-key | xargs)
      fi
    '';
  };

  # === SYSTEM TOOLS ===
  programs.firefox.enable = true;
  nix.package = pkgs.nixVersions.nix_2_18;

  # === PROFILES ===
  myProfiles.handheld.enable = false;

  # === PROFILE STATE FILE ===
  systemd.services.profile-default-handheld = {
    description = "Default NixOS profile: handheld";
    wantedBy = [ "multi-user.target" ];
    after = [ "systemd-tmpfiles-setup.service" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "/bin/sh -c 'echo handheld > /run/nixos-profile-mode'";
    };
  };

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

  # === CLI PROFILE SWITCH ===
  environment.systemPackages = with pkgs; [
    (writeShellScriptBin "profile" ''
      set -e
      case "$1" in
        docked)
          echo docked > /run/nixos-profile-mode
          ;;
        handheld)
          echo handheld > /run/nixos-profile-mode
          ;;
        *)
          echo "Usage: profile docked|handheld"
          exit 1
          ;;
      esac
    '')
  ];

  # === AUTO DOCK DETECTION ===
  systemd.services.detect-dock = {
    description = "Detect external display (dock vs handheld)";
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = ''
        /bin/sh -c '
          sleep 5
          for f in /sys/class/drm/card*-DP-*/status; do
            if [ "$(cat $f)" = "connected" ]; then
              echo docked > /run/nixos-profile-mode
              exit 0
            fi
          done
          echo handheld > /run/nixos-profile-mode
        '
      '';
    };
  };

  # === LOG LIMITS ===
  services.journald.extraConfig = ''
    SystemMaxUse=200M
    RuntimeMaxUse=100M
    MaxRetentionSec=7day
  '';

# === ENVIRONMENT - OpenAI API Key dla aplikacji GUI ===
  environment.etc."profile.d/openai-key.sh".text = ''
    # Load OpenAI API key for all applications
    if [ -f "$HOME/.config/secrets/openai-key" ]; then
      export $(cat "$HOME/.config/secrets/openai-key" | xargs)
    fi
  '';

}
