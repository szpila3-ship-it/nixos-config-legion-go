{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    git
    vim
    wget
    curl
    htop
    fastfetch
    tree
  ];
  
  # Git config globalnie
  programs.git = {
    enable = true;
    config = {
      init.defaultBranch = "main";
    };
  };
}
