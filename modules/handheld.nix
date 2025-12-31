{ config, lib, pkgs, ... }:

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

  # Klawiatura ekranowa – Maliit (TYLKO handheld)
  systemd.user.services.maliit-server = {
    description = "Maliit virtual keyboard";
    wantedBy = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.maliit-framework}/bin/maliit-server";
      Restart = "on-failure";
      Environment = "MALIIT_DISABLE_HW_KEYBOARD=1";
    };
  };

  # Globalnie dla sesji (też OK)
  environment.sessionVariables = {
    MALIIT_DISABLE_HW_KEYBOARD = "1";
  };
}
