{ config, lib, pkgs, ... }:

let
  cfg = config.handheld;
in
{
  options.handheld.enable = lib.mkEnableOption "Enable handheld profile";

  config = lib.mkIf cfg.enable {
    services.upower.enable = true;

    environment.systemPackages = with pkgs; [
      steam
      gamemode
    ];
  };
}
