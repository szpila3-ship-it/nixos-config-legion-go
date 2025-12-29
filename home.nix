{ config, pkgs, lib, inputs, ... }:

{
  imports = [
    ./home-modules/default.nix
  ];

  home.username = "draxmen";
  home.homeDirectory = "/home/draxmen";
  home.stateVersion = "24.05";

  # Pakiety użytkownika (opcjonalnie - można też w systemPackages)
  home.packages = with pkgs; [
    # Dodaj tutaj pakiety specyficzne dla użytkownika
  ];

  # Programy Home Manager
  programs = {
    git = {
      enable = true;
      userName = "draxmen";
      userEmail = "draxmen@example.com"; # Zmień na swoje
    };

    bash = {
      enable = true;
      enableCompletion = true;
    };
  };

  # Pliki konfiguracyjne
  home.file = {
    # Przykład: .bashrc, .config, etc.
  };
}

