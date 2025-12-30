{ config, lib, ... }:

lib.mkIf config.myProfiles.handheld.enable {

  # Agresywne oszczędzanie energii
  services.tlp.settings = {
    CPU_MAX_PERF_ON_BAT = 50;
  };

  # Touch-friendly Plasma
  environment.variables.KWIN_TOUCHSCREEN_MODE = "1";

  # Handheld UX: suspend on power key
  services.logind.extraConfig = lib.mkAfter ''
    HandlePowerKey=suspend
  '';
}
