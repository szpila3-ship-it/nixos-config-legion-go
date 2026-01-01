{ pkgs, ... }:

{
  programs.bash.enable = true;

  services.mako.enable = true;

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

  programs.git = {
    enable = true;
    settings.user = {
      name = "draxmen";
      email = "draxmen@localhost";
  };
};

}
