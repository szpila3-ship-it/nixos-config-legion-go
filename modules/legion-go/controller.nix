{ config, pkgs, ... }:

{
  # Controller support
  hardware.xone.enable = true;  # Xbox controller
  hardware.xpadneo.enable = true;  # Xbox Bluetooth
  
  # Steam controller support
  hardware.steam-hardware.enable = true;
  
  # Input group dla gamepad access
  users.users.draxmen.extraGroups = [ "input" ];
}
