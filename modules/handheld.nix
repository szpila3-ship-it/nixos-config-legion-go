{ config, pkgs, ... }:

{
  # ═══════════════════════════════════════════════════════════════════════════
  # HANDHELD.NIX - Wsparcie dla Lenovo Legion Go
  # ═══════════════════════════════════════════════════════════════════════════
  # Natywna integracja kontrolerów Legion Go, TDP GUI, fan control.
  # Wykorzystuje Handheld Daemon dla pełnej funkcjonalności urządzenia.
  # ═══════════════════════════════════════════════════════════════════════════

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ HANDHELD DAEMON                                                     │
  # └─────────────────────────────────────────────────────────────────────┘
  # Oficjalne wsparcie dla Legion Go:
  # - Kontrolery działają jako xinput (natywnie w grach)
  # - GUI do kontroli TDP, fan curves, power profiles
  # - Mapowanie przycisków Legion Space, kontrolerów
  # - Gyro support
  
  services.handheld-daemon = {
    enable = true;
    user = "draxmen";
  };

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ UDEV RULES - Legion Go Controllers                                 │
  # └─────────────────────────────────────────────────────────────────────┘
  # Reguły dostępu do kontrolerów bez uprawnień root
  
  services.udev.extraRules = ''
    # Legion Go Controllers - integracja z handheld-daemon
    # Vendor ID: 17ef (Lenovo)
    KERNEL=="hidraw*", ATTRS{idVendor}=="17ef", TAG+="uaccess"
    
    # Xbox-style controllers (tryb kompatybilności)
    # Vendor ID: 045e (Microsoft)
    KERNEL=="hidraw*", ATTRS{idVendor}=="045e", TAG+="uaccess"
    
    # Legion Space button (fizyczny przycisk na urządzeniu)
    SUBSYSTEM=="usb", ATTRS{idVendor}=="17ef", TAG+="uaccess"
  '';

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ POWER PROFILES                                                      │
  # └─────────────────────────────────────────────────────────────────────┘
  # UWAGA: power-profiles-daemon jest wyłączony w gaming.nix (konflikt z TLP)
  # Handheld Daemon może współpracować z TLP

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ PAKIETY                                                             │
  # └─────────────────────────────────────────────────────────────────────┘
  # UWAGA: Wszystkie pakiety zostały przeniesione do modules/packages.nix
  # Tam znajdziesz: powertop (monitoring energii)
  # Opcjonalnie możesz dodać corectrl jako backup GUI
}
