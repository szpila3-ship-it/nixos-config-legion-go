{ lib, ... }:

{
  options.myProfiles = {
    handheld.enable = lib.mkEnableOption "Handheld profile";
    desktop.enable  = lib.mkEnableOption "Desktop profile";
    gaming.enable   = lib.mkEnableOption "Gaming profile";
  };

  config.myProfiles = {
    handheld.enable = false;
    desktop.enable  = true;
    gaming.enable   = false;
  };
}

