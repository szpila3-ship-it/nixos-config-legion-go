{ config, pkgs, ... }:

{
  users.users.draxmen = {
    isNormalUser = true;
    description = "Draxmen";
    
    extraGroups = [ 
      "wheel" 
      "networkmanager" 
      "video" 
      "audio" 
      "input"
      "gamemode"
    ];
    
    shell = pkgs.bash;
    initialPassword = "changeme";
  };

  security.sudo.wheelNeedsPassword = true;
  
  # Bash aliases
  programs.bash.shellAliases = {
    rb = "sudo nixos-rebuild switch --flake /etc/nixos#legion-go";
    update = "cd /etc/nixos && sudo nix flake update && rb";
    cleanup = "sudo nix-collect-garbage -d";
  };
}
