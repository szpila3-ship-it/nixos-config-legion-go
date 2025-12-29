{ config, pkgs, ... }:

{
  # ═══════════════════════════════════════════════════════════════════════════
  # DESKTOP.NIX - Konfiguracja środowiska graficznego
  # ═══════════════════════════════════════════════════════════════════════════
  # Środowisko graficzne KDE Plasma z konfiguracją dla urządzeń dotykowych.
  # Zawiera ustawienia wyświetlacza, audio, bluetooth i klawiatury ekranowej.
  # ═══════════════════════════════════════════════════════════════════════════

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ XSERVER - Podstawowa konfiguracja                                  │
  # └─────────────────────────────────────────────────────────────────────┘
  
  services.xserver = {
    enable = true;
    videoDrivers = [ "amdgpu" ];    # Sterownik dla GPU AMD (Legion Go: AMD Z1 Extreme)
    xkb.layout = "pl";              # Układ klawiatury polski
  };

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ DISPLAY MANAGER - SDDM                                              │
  # └─────────────────────────────────────────────────────────────────────┘
  # Ekran logowania z wsparciem Wayland
  
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;          # Wayland zamiast X11 (lepsze dla dotykowych)
  };

  # Automatyczne logowanie użytkownika (wygodne dla handheld)
  services.displayManager.autoLogin = {
    enable = true;
    user = "draxmen";
  };

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ ŚRODOWISKO GRAFICZNE - KDE PLASMA 6                                 │
  # └─────────────────────────────────────────────────────────────────────┘
  
  services.desktopManager.plasma6.enable = true;

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ URZĄDZENIA WEJŚCIOWE - TOUCHSCREEN                                  │
  # └─────────────────────────────────────────────────────────────────────┘
  # Konfiguracja ekranu dotykowego i touchpada
  
  services.libinput = {
    enable = true;
    touchpad.naturalScrolling = true;   # Odwrócone przewijanie (jak na mobilnych)
    touchpad.tapping = true;            # Tap = kliknięcie
  };

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ AUDIO - PIPEWIRE                                                    │
  # └─────────────────────────────────────────────────────────────────────┘
  # Nowoczesny serwer audio zastępujący PulseAudio
  
  hardware.pulseaudio.enable = false;   # Wyłączamy PulseAudio
  security.rtkit.enable = true;         # Realtime kit dla niskich latencji
  
  services.pipewire = {
    enable = true;
    alsa.enable = true;                 # Kompatybilność ALSA
    alsa.support32Bit = true;           # ALSA dla aplikacji 32-bit (gry)
    pulse.enable = true;                # Emulacja PulseAudio API
  };

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ BLUETOOTH                                                           │
  # └─────────────────────────────────────────────────────────────────────┘
  
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;                 # Bluetooth włączony od startu
  };
  
  services.blueman.enable = true;       # GUI manager Bluetooth

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ HIGH DPI / SKALOWANIE                                               │
  # └─────────────────────────────────────────────────────────────────────┘
  # Legion Go ma ekran 1920x1200 @ 8.8" = wysoka gęstość pikseli
  # Skalowanie 2x dla czytelności
  
  environment.variables = {
    GDK_SCALE = "2";                    # Skalowanie dla GTK apps
    QT_AUTO_SCREEN_SCALE_FACTOR = "1";  # Auto-skalowanie dla Qt apps
  };

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ KDE PLASMA - PRZYWRACANIE SESJI                                     │
  # └─────────────────────────────────────────────────────────────────────┘
  # Automatyczne przywracanie ostatniej sesji po restarcie
  
  environment.etc."xdg/ksmserverrc".text = ''
    [General]
    loginMode=restorePreviousLogout
  '';

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ KLAWIATURA EKRANOWA - MALIIT                                        │
  # └─────────────────────────────────────────────────────────────────────┘
  # Automatyczne uruchomienie serwera klawiatury wirtualnej
  
  systemd.user.services.maliit-server = {
    description = "Maliit virtual keyboard server";
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.maliit-framework}/bin/maliit-server";
      Restart = "on-failure";
    };
  };

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ XDG DESKTOP PORTAL - Wayland Screen Sharing                         │
  # └─────────────────────────────────────────────────────────────────────┘
  # Niezbędne dla screen sharing w Discord, OBS, Zoom, etc na Wayland
  
  xdg.portal = {
  enable = true;
  extraPortals = with pkgs; [
    kdePackages.xdg-desktop-portal-kde  # Backend dla KDE Plasma
    xdg-desktop-portal-gtk              # Fallback dla aplikacji GTK
  ];
  config.common.default = "kde";
};
}
