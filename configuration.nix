{ config, pkgs, ... }:

{
  # ═══════════════════════════════════════════════════════════════════════════
  # CONFIGURATION.NIX - Główny plik konfiguracyjny NixOS
  # ═══════════════════════════════════════════════════════════════════════════
  # Importuje wszystkie moduły konfiguracyjne systemu.
  # Ten plik pozostaje minimalny - cała konfiguracja jest w modułach.
  # ═══════════════════════════════════════════════════════════════════════════

  imports = [
    # ── Hardware ──
    ./hardware-configuration.nix   # Wygenerowane automatycznie przez NixOS
    
    # ── Moduły systemu (./modules/) ──
    ./modules/system.nix           # Podstawy: kernel, użytkownik, boot
    ./modules/packages.nix         # Wszystkie pakiety (skonsolidowane)
    ./modules/networking.nix       # Sieć i optymalizacje TCP
    
    # ── Desktop & Gaming ──
    ./modules/desktop.nix          # KDE Plasma, audio, Bluetooth
    ./modules/gaming.nix           # Steam, GameScope, GPU, TLP
    
    # ── Legion Go Specific ──
    ./modules/handheld.nix         # Handheld Daemon, kontrolery
    ./modules/docking.nix          # Auto-montowanie, NTFS, dyski USB
  ];

  # Wersja systemu (NIE ZMIENIAĆ po instalacji)
  # Określa kompatybilność dla stateful data
  system.stateVersion = "24.05";
}
