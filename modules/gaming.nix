{ config, lib, pkgs, ... }:

{
  programs.steam = {
    enable = true;
    gamescopeSession.enable = true;
  };

  services.udev.packages = with pkgs; [
    game-devices-udev-rules
  ];
}
