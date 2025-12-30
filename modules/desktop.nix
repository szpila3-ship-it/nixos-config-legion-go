{ pkgs, ... }:

{
  # Wymagane dla sesji graficznej (Wayland)
  services.xserver.enable = true;

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  # ============================================================
  # AUTOLOGIN
  # ============================================================
  services.displayManager.autoLogin = {
    enable = true;
    user = "draxmen";
  };
  services.displayManager.defaultSession = "plasma";

  services.desktopManager.plasma6.enable = true;

  # Touch / trackpad / kontrolery
  services.libinput.enable = true;

  # Wymuszenie Waylanda (brak fallbacków X11)
  environment.sessionVariables = {
    QT_QPA_PLATFORM = "wayland";
    QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
    MOZ_ENABLE_WAYLAND = "1";
    NIXOS_OZONE_WL = "1";
  };

  # Input Method - IBUS (dla klawiatury ekranowej)
  # Uwaga: W NixOS 24.05 składnia może się różnić
  # Jeśli nie działa, skonfiguruj przez Home Manager lub usuń tę sekcję
  # i18n.inputMethod.enabled = "ibus";
  # Klawiatura ekranowa – Maliit
  systemd.user.services.maliit-server = {
    description = "Maliit virtual keyboard";
    wantedBy = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.maliit-framework}/bin/maliit-server";
      Restart = "on-failure";
    };
  };
}
