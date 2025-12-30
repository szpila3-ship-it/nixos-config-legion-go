{ config, lib, ... }:

lib.mkIf config.myProfiles.handheld.enable {

  # Agresywne oszczędzanie energii
  services.tlp.settings = {
    CPU_MAX_PERF_ON_BAT = 50;
  };

  # Tryb dotykowy
  environment.variables.KWIN_TOUCHSCREEN_MODE = "1";

  # Zachowanie przycisku power
  services.logind.extraConfig = ''
    HandlePowerKey=suspend
  '';
}
