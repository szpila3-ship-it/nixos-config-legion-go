{ config, pkgs, ... }:

{
  networking = {
    networkmanager.enable = true;
    
    # Firewall
    firewall = {
      enable = true;
      allowedTCPPorts = [ ];
      allowedUDPPorts = [ ];
    };
  };
  
  # Faster DNS
  networking.nameservers = [ "1.1.1.1" "8.8.8.8" ];
}
