{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./profiles.nix
  ];

  system.stateVersion = "26.05";
}
