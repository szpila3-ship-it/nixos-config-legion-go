{ config, pkgs, ... }:

{
  # KDE Plasma 6
  services.desktopManager.plasma6.enable = true;
  
  # X11 settings
  services.xserver = {
    enable = true;
    xkb.layout = "pl";
    dpi = 135;  # dla 8.8" ekranu Legion Go
  };
  
  # Touchscreen & input
  services.libinput = {
    enable = true;
    touchpad = {
      naturalScrolling = true;
      tapping = true;
    };
  };

  # Minimalna KDE - bez bloatware
  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    elisa
    gwenview
    okular
    kate
    khelpcenter
    konsole
    ark
    spectacle
    kwrited
    plasma-browser-integration
  ];

  # KDE essentials
  environment.systemPackages = with pkgs.kdePackages; [
    kscreen
    plasma-nm
    bluedevil
    powerdevil
    discover
    dolphin
  ];
}
