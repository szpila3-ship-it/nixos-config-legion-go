{ config, pkgs, lib, ... }:

{
  home.username = "draxmen";
  home.homeDirectory = "/home/draxmen";

  # === WERSJA HOME MANAGER ===
  home.stateVersion = "24.05";



  # === PAKIETY UŻYTKOWNIKA ===
  home.packages = with pkgs; [
    vscodium
    signal-desktop
    telegram-desktop
    fastfetch
    google-chrome
  ];

  # === PROGRAMY ===
  programs.git = {
    enable = true;
    userName = "draxmen";
    userEmail = "draxmen@example.com";
  };

  programs.bash = {
    enable = true;
    enableCompletion = true;
  };

  # === XDG ===
  xdg.enable = true;

}
