{ lib, ... }:

{
  options.myProfiles = {
    handheld.enable = lib.mkEnableOption "Handheld mode";
    docked.enable   = lib.mkEnableOption "Docked mode";
  };
}
