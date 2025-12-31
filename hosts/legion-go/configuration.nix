{ config, pkgs, lib, ... }:

{
  imports = [
  ./hardware-configuration.nix
  ./profiles.nix

  ../../modules/system.nix
  ../../modules/networking.nix
  ../../modules/packages.nix
  ../../modules/desktop.nix
  ../../modules/handheld.nix
  ../../modules/docking.nix
  ../../modules/gaming.nix
];

  system.stateVersion = "24.05";
}
