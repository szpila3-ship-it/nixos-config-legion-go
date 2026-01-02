{ config, pkgs, lib, ... }:

{
  imports = [
    ./hardware-configuration.nix
    
    # System
    ./modules/system/boot.nix
    ./modules/system/kernel.nix
    ./modules/system/hardware.nix
    ./modules/system/network.nix
    
    # Desktop
    ./modules/desktop/plasma.nix
    ./modules/desktop/sddm.nix
    ./modules/desktop/fonts.nix
    
    # Gaming
    ./modules/gaming/steam.nix
    ./modules/gaming/gamemode.nix
    ./modules/gaming/tools.nix
    
    # Apps
    ./modules/apps/browsers.nix
    ./modules/apps/terminals.nix
    ./modules/apps/development.nix

    # Legion Go specific
    ./modules/legion-go/controller.nix
    ./modules/legion-go/display.nix
    ./modules/legion-go/performance.nix
    
    # User
    ./users/draxmen.nix
  ];

  # Flakes
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  
  # Locale
  time.timeZone = "Europe/Warsaw";
  i18n.defaultLocale = "pl_PL.UTF-8";
  
  console = {
    font = "Lat2-Terminus16";
    keyMap = "pl";
  };

  # Hostname
  networking.hostName = "legion-go";

  system.stateVersion = "24.11";
}
