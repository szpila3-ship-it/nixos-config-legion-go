{ config, pkgs, lib, ... }:

{
  home.username = "draxmen";
  home.homeDirectory = "/home/draxmen";

  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    vscodium
    signal-desktop
    telegram-desktop
    fastfetch
  ];

  programs.bash.enable = true;

  programs.git = {
    enable = true;
    userName = "draxmen";
    userEmail = "draxmen@localhost";
  };

  services.mako.enable = true;

  # Maliit – BEZ myProfiles
  systemd.user.services.maliit-server = {
    Unit = {
      Description = "Maliit Input Method";
      After = [ "graphical-session.target" ];
    };

    Service = {
      ExecStart = "${pkgs.maliit-framework}/bin/maliit-server";
      Restart = "on-failure";
    };

    Install = {
      WantedBy = [ "default.target" ];
    };
  };
}
