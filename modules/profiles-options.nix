{ lib, ... }:

{
  options.myProfiles.handheld.enable =
    lib.mkEnableOption "Handheld mode (battery / touch / limits)";
}
