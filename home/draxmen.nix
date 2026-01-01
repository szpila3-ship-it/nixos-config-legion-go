{ config, pkgs, lib, ... }:

{
  home.username = "draxmen";
  home.homeDirectory = "/home/draxmen";

  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

  imports = [
    ./programs.nix
    ./aliases.nix
    ./services.nix
    ./services.nix
    ./fastfetch.nix
    #./terminal.nix
    #./kde.nix
  ];


}
