{ config, pkgs, lib, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "legion-go";
  time.timeZone = "Europe/Warsaw";

  i18n.defaultLocale = "pl_PL.UTF-8";
 i18n.extraLocaleSettings = {
   LC_ADDRESS = "pl_PL.UTF-8";
   LC_IDENTIFICATION = "pl_PL.UTF-8";
   LC_MEASUREMENT = "pl_PL.UTF-8";
   LC_MONETARY = "pl_PL.UTF-8";
   LC_NAME = "pl_PL.UTF-8";
   LC_NUMERIC = "pl_PL.UTF-8";
   LC_PAPER = "pl_PL.UTF-8";
   LC_TELEPHONE = "pl_PL.UTF-8";
   LC_TIME = "pl_PL.UTF-8";
};

   services.xserver = {
  layout = "pl";
  xkbVariant = "";
};



  services.xserver.enable = true;
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;
  
  programs.firefox.enable = true;

 users.mutableUsers = true;
  
 users.users.draxmen = {
    isNormalUser = true;
    description = "draxmen";
    extraGroups = [
      "wheel"        # sudo
      "networkmanager"
      "audio"
      "video"
      "input"
      "lp"
    ];
};
  myProfiles.handheld.enable = false;  # ← DOMYŚLNIE DOCK

  system.stateVersion = "24.05";
}
