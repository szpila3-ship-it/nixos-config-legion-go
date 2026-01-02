{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Performance overlay
    mangohud
    goverlay
    
    # Game launchers
    # heroic  # Epic/GOG (dodaj jak potrzeba)
    # lutris  # Wine/Proton manager
    
    # Utilities
    gamescope
    gamemode
    
    # Benchmarking
    # glxinfo
    # vulkan-tools
  ];
}
