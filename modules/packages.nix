{ config, pkgs, lib, ... }:

{
  environment.systemPackages = with pkgs; [

    # ============================================================
    # PODSTAWOWE NARZĘDZIA
    # ============================================================
    vim
    nano
    git
    wget
    
    #=============================================================
    # Google Chrome z optymalizacjami Wayland
    #=============================================================
    (google-chrome.override {
      commandLineArgs = [
        "--enable-features=UseOzonePlatform,WaylandWindowDecorations"
        "--ozone-platform=wayland"
        "--enable-wayland-ime"
      ];
    })
    firefox

    # ============================================================
    # ARCHIWA / KOMPRESJA
    # ============================================================
    unzip
    zip
    unrar
    unar
    p7zip
    gzip
    bzip2
    xz

    # ============================================================
    # SPELLCHECK – JĘZYK POLSKI
    # ============================================================
    hunspell
    hunspellDicts.pl-pl

    # ============================================================
    # KLAWIATURA EKRANOWA (Wayland)
    # ============================================================
    maliit-framework
    maliit-keyboard
    ibus
    ibus-engines.table
    # ============================================================
    # EDYTORY / DEV
    # ============================================================
    vscodium
    poedit

    # ============================================================
    # IKONY / WYGLĄD
    # ============================================================
    gnome.adwaita-icon-theme
    papirus-icon-theme

    # ============================================================
    # SYSTEM / DIAGNOSTYKA
    # ============================================================
    rustdesk
    qdirstat
    tealdeer
    fastfetch
    mesa-demos
    powertop
    lm_sensors
    htop

    # ============================================================
    # AUDIO / PIPEWIRE
    # ============================================================
    pavucontrol
    helvum
    qpwgraph

    # ============================================================
    # SIEC / TORRENT
    # ============================================================
    qbittorrent

    # ============================================================
    # KOMUNIKATORY
    # ============================================================
    discord
    signal-desktop
    telegram-desktop

    # ============================================================
    # KDE / MULTIMEDIA
    # ============================================================
    kdePackages.kdenlive
    avidemux
    haruna

    # ============================================================
    # NARZĘDZIA KDE
    # ============================================================
    kdePackages.kate
    kdePackages.plasma-browser-integration
    kdePackages.kconfig
    kdePackages.kservice

    # ============================================================
    # DOCK / JASNOŚĆ / ZASILANIE
    # ============================================================
    ddcutil
    brightnessctl
    acpi

    # ============================================================
    # WAYLAND / DISPLAY
    # ============================================================
    wdisplays

    # ============================================================
    # LEGION GO – GPU / INPUT
    # ============================================================
    radeontop
    antimicrox
    xorg.xinput

    # ============================================================
    # CZCIONKI
    # ============================================================
    google-fonts

    # ============================================================
    # LAUNCHERY GIER (Steam / Non-Steam / Wine)
    # ============================================================
    lutris            # Uniwersalny launcher (Steam, Wine, emulatory)
    heroic            # Epic Games Store / GOG (native)
    bottles           # Zarządzanie prefixami Wine w kontenerach
    # faugus-launcher   # Frontend do gier Windows (Wine/Proton) - nie dostępny w nixpkgs

    # ============================================================
    # NARZĘDZIA GAMINGOWE / PROTON / OVERLAY
    # ============================================================
    mangohud          # Overlay FPS, temperatury, frametime
    goverlay          # GUI do konfiguracji MangoHud
    protonup-qt       # Zarządzanie Proton-GE / Wine-GE
    protontricks      # Winetricks dla Proton (Steam)
    winetricks        # Konfiguracja prefixów Wine
    gamescope         # Compositor do gier (SteamOS-like)

    # ============================================================
    # NTFS support
    # ============================================================
    ntfs3g

    # ============================================================
    # USB & Dyski
    # ============================================================
    usbutils
    pciutils
    smartmontools

    # ============================================================
    # Sieć
    # ============================================================
    iftop
    speedtest-cli


  ];
}

