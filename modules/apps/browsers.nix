{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    firefox
    google-chrome
  ];
  
  # Firefox config
  programs.firefox = {
    enable = true;
    preferences = {
      "widget.use-xdg-desktop-portal.file-picker" = 1;
    };
  };
}
