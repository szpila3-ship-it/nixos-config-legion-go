{ config, pkgs, ... }:

{
  # ═══════════════════════════════════════════════════════════════════════════
  # PACKAGES.NIX - Wszystkie pakiety systemowe
  # ═══════════════════════════════════════════════════════════════════════════
  # Centralna lista wszystkich pakietów zainstalowanych w systemie.
  # Podzielone na kategorie dla łatwego zarządzania.
  # ═══════════════════════════════════════════════════════════════════════════

  environment.systemPackages = with pkgs; [

    # ┌─────────────────────────────────────────────────────────────────────┐
    # │ PODSTAWOWE NARZĘDZIA SYSTEMOWE                                      │
    # └─────────────────────────────────────────────────────────────────────┘
    # Podstawowe narzędzia CLI niezbędne do administracji systemu
    
    vim                    # Edytor tekstu
    nano                   # Prosty edytor dla początkujących
    wget                   # Pobieranie plików z internetu
    git                    # System kontroli wersji
    htop                   # Interaktywny monitor procesów
    btop                   # Zaawansowany monitor zasobów z ładnym UI
    rsync                  # Synchronizacja i backup plików
    psmisc                 # Dodatkowe narzędzia procesów (killall, fuser, etc)
    tealdeer               # Szybka pomoc dla poleceń CLI (tldr)
    fastfetch              # Informacje o systemie z logo

    # ┌─────────────────────────────────────────────────────────────────────┐
    # │ ARCHIWIZACJA I KOMPRESJA                                            │
    # └─────────────────────────────────────────────────────────────────────┘
    # Obsługa różnych formatów archiwów
    
    zip                    # Tworzenie archiwów ZIP
    unzip                  # Rozpakowywanie ZIP
    unrar                  # Rozpakowywanie RAR
    p7zip                  # 7z, ISO, CAB, ARJ i inne formaty
    xz                     # Kompresja XZ, LZMA
    bzip2                  # Kompresja BZ2
    gzip                   # Kompresja GZ
    unar                   # Uniwersalny dekompressor (wolna alternatywa dla unrar)

    # ┌─────────────────────────────────────────────────────────────────────┐
    # │ PRZEGLĄDARKI INTERNETOWE                                            │
    # └─────────────────────────────────────────────────────────────────────┘
    
    firefox                # Przeglądarka Mozilla Firefox
    
    # Google Chrome z optymalizacjami Wayland
    (google-chrome.override {
      commandLineArgs = [
        "--enable-features=UseOzonePlatform,WaylandWindowDecorations"
        "--ozone-platform=wayland"
        "--enable-wayland-ime"
      ];
    })

    # ┌─────────────────────────────────────────────────────────────────────┐
    # │ ŚRODOWISKO GRAFICZNE KDE PLASMA                                     │
    # └─────────────────────────────────────────────────────────────────────┘
    # Dodatkowe aplikacje i narzędzia dla KDE
    
    kdePackages.kate                      # Zaawansowany edytor tekstu
    kdePackages.plasma-browser-integration # Integracja przeglądarki z Plasma
    kdePackages.kconfig                   # System konfiguracji KDE
    kdePackages.kservice                  # Framework usług KDE
    
    dconf-editor                          # Edytor ustawień systemowych

    # ┌─────────────────────────────────────────────────────────────────────┐
    # │ KLAWIATURA EKRANOWA                                                 │
    # └─────────────────────────────────────────────────────────────────────┘
    # Wirtualne klawiatury dla urządzeń dotykowych (Legion Go)
    
    maliit-keyboard        # Klawiatura mobilna
    maliit-framework       # Framework dla Maliit

    # ┌─────────────────────────────────────────────────────────────────────┐
    # │ GRAFIKA I MULTIMEDIA                                                │
    # └─────────────────────────────────────────────────────────────────────┘
    
    kdePackages.kdenlive   # Edytor wideo (nieliniowy)
    avidemux               # Prosty edytor wideo
    haruna                 # Odtwarzacz wideo (mpv frontend)
    mesa-demos             # Testy OpenGL (zawiera glxgears)

    # ┌─────────────────────────────────────────────────────────────────────┐
    # │ AUDIO                                                               │
    # └─────────────────────────────────────────────────────────────────────┘
    # Kontrola i routing audio (PipeWire)
    
    pavucontrol            # PulseAudio Volume Control - GUI do zarządzania audio
    helvum                 # Graficzny patchbay dla PipeWire
    qpwgraph               # Qt patchbay dla PipeWire/JACK

    # ┌─────────────────────────────────────────────────────────────────────┐
    # │ GAMING - LAUNCHERY I KOMPATYBILNOŚĆ                                 │
    # └─────────────────────────────────────────────────────────────────────┘
    
    lutris                 # Uniwersalny launcher dla gier
    heroic                 # Launcher Epic Games + GOG
    bottles                # Manager Wine prefixes (Windows apps/games)
    faugus-launcher        # Launcher do gier z różnych platform
    
    # ┌─────────────────────────────────────────────────────────────────────┐
    # │ GAMING - NARZĘDZIA I OPTYMALIZACJA                                  │
    # └─────────────────────────────────────────────────────────────────────┘
    
    gamescope              # Mikrokompozytor dla gier (FSR, upscaling)
    mangohud               # Overlay FPS, temp, usage w grach
    goverlay               # GUI do konfiguracji MangoHud
    protonup-qt            # Manager wersji Proton
    protontricks           # Winetricks dla gier Steam Proton
    winetricks             # Skrypty instalacyjne dla Wine
    ryzenadj               # Kontrola TDP dla CPU AMD (handheld)
    steamtinkerlaunch      # Zaawansowane modding i konfiguracja gier Steam

    # ┌─────────────────────────────────────────────────────────────────────┐
    # │ GAMING - EMULATORY                                                  │
    # └─────────────────────────────────────────────────────────────────────┘
    
    retroarch              # Frontend dla wielu emulatorów
    dolphin-emu            # Emulator GameCube/Wii
    pcsx2                  # Emulator PlayStation 2

    # ┌─────────────────────────────────────────────────────────────────────┐
    # │ HANDHELD - MONITORING I KONTROLA (LEGION GO)                        │
    # └─────────────────────────────────────────────────────────────────────┘
    
    radeontop              # Monitor GPU AMD w czasie rzeczywistym
    lm_sensors             # Odczyt temperatur CPU/GPU
    acpi                   # Status baterii i zarządzanie energią
    powertop               # Analiza zużycia energii i optymalizacja
    
    # ┌─────────────────────────────────────────────────────────────────────┐
    # │ HANDHELD - WYŚWIETLACZ I INPUT                                      │
    # └─────────────────────────────────────────────────────────────────────┘
    
    wdisplays              # GUI konfiguracji wyświetlaczy (Wayland)
    brightnessctl          # Kontrola jasności ekranu z CLI
    antimicrox             # Mapowanie gamepad -> klawiatura/mysz
    xorg.xinput            # Konfiguracja urządzeń wejściowych

    # ┌─────────────────────────────────────────────────────────────────────┐
    # │ DOCKING - DYSKI I USB                                               │
    # └─────────────────────────────────────────────────────────────────────┘
    
    ntfs3g                 # Sterownik NTFS (alternatywa dla buggy ntfs3)
    usbutils               # Narzędzia USB (lsusb)
    pciutils               # Narzędzia PCI (lspci)
    smartmontools          # Monitoring zdrowia dysków (SMART)

    # ┌─────────────────────────────────────────────────────────────────────┐
    # │ NETWORKING - MONITORING I TESTY                                     │
    # └─────────────────────────────────────────────────────────────────────┘
    
    iftop                  # Monitor ruchu sieciowego w czasie rzeczywistym
    speedtest-cli          # Test prędkości internetu (CLI)
    iperf3                 # Test prędkości sieci lokalnej (LAN benchmark)
    mtr                    # Traceroute + ping combo (diagnoza połączeń)

    # ┌─────────────────────────────────────────────────────────────────────┐
    # │ ZDALNE ZARZĄDZANIE                                                  │
    # └─────────────────────────────────────────────────────────────────────┘
    
    rustdesk               # Zdalny pulpit (open source alternatywa dla TeamViewer)

    # ┌─────────────────────────────────────────────────────────────────────┐
    # │ NARZĘDZIA DEWELOPERSKIE                                             │
    # └─────────────────────────────────────────────────────────────────────┘
    
    vscodium               # VS Code bez telemetrii Microsoft
    poedit                 # Edytor plików tłumaczeń (.po)

    # ┌─────────────────────────────────────────────────────────────────────┐
    # │ KOMUNIKATORY                                                        │
    # └─────────────────────────────────────────────────────────────────────┘
    
    discord                # Komunikator dla graczy
    signal-desktop         # Bezpieczny komunikator (E2E encryption)
    telegram-desktop       # Komunikator Telegram

    # ┌─────────────────────────────────────────────────────────────────────┐
    # │ NARZĘDZIA SYSTEMOWE I ADMINISTRACJA                                 │
    # └─────────────────────────────────────────────────────────────────────┘
    
    qdirstat               # Analiza użycia dysku (graficzny)
    qbittorrent            # Klient torrent
    ddcutil                # Kontrola monitorów przez DDC/CI
    kdePackages.kdeconnect-kde  # Integracja telefon <-> desktop
    syncthing              # Synchronizacja plików między urządzeniami

    # ┌─────────────────────────────────────────────────────────────────────┐
    # │ SPRAWDZANIE PISOWNI                                                 │
    # └─────────────────────────────────────────────────────────────────────┘
    
    hunspell               # Silnik sprawdzania pisowni
    hunspellDicts.pl-pl    # Słownik polski

    # ┌─────────────────────────────────────────────────────────────────────┐
    # │ CZCIONKI                                                            │
    # └─────────────────────────────────────────────────────────────────────┘
    
    google-fonts           # Kolekcja czcionek Google

    # ┌─────────────────────────────────────────────────────────────────────┐
    # │ IKONY I MOTYWY                                                      │
    # └─────────────────────────────────────────────────────────────────────┘
    
    adwaita-icon-theme     # Domyślne ikony GNOME
    papirus-icon-theme     # Nowoczesne ikony Papirus

  ];

  # ═══════════════════════════════════════════════════════════════════════════
  # DODATKOWE CZCIONKI SYSTEMOWE
  # ═══════════════════════════════════════════════════════════════════════════
  # Czcionki zainstalowane na poziomie systemu (fonts.packages)
  
  fonts.packages = with pkgs; [
    noto-fonts                # Uniwersalne czcionki Unicode
    noto-fonts-color-emoji    # Emoji w kolorze
    liberation_ttf            # Zamienniki dla czcionek Microsoft
    fira-code                 # Czcionka dla programistów (ligatures)
  ];
}
