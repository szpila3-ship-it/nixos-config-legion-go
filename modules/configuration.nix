{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules/system.nix
    ./modules/packages.nix      # <-- NOWY! Wszystkie pakiety tutaj
    ./modules/gaming.nix
    ./modules/desktop.nix
    ./modules/docking.nix
    ./modules/networking.nix
    ./modules/handheld.nix
  ];

  # Wersja systemu
  system.stateVersion = "24.05";
}
