{ config, pkgs, lib, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules/default.nix
  ];

  system.stateVersion = "24.05";
}
