{ config, pkgs, ... }:

{
  programs.steam = {
    enable = true;
    
    # Remote Play
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    
    # Gamescope session (Steam Deck mode)
    gamescopeSession.enable = true;
    
    # Proton GE
    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
  };
  
  # Steam udev rules
  hardware.steam-hardware.enable = true;
}
