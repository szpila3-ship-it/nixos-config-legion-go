{ pkgs, ... }:

{
  programs.bash.enable = true;

  services.mako.enable = true;

  # home/services.nix
systemd.user.services.maliit-server = {
  Unit = {
    Description = "Maliit Input Method";
    After = [ "graphical-session.target" ];
  };

  Service = {
    ExecStart = "${pkgs.maliit-framework}/bin/maliit-server";
    Restart = "on-failure";
    Environment = "MALIIT_DISABLE_HW_KEYBOARD=1";  # ✅ DODAJ TO
  };

  Install = {
    WantedBy = [ "default.target" ];
  };
};

  programs.git = {
    enable = true;
    settings.user = {
      name = "draxmen";
      email = "draxmen@localhost";
  };
};

}
