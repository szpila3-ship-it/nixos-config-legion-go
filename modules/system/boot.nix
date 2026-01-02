{ config, pkgs, ... }:

{
  boot.loader = {
    efi = {
      canTouchEfiVariables = true;
      efiSysMountPoint = "/boot";
    };
    
    grub.enable = false;
    systemd-boot.enable = false;
    
    refind = {
      enable = true;
      extraConfig = ''
        timeout 5
        use_graphics_for linux
        hideui singleuser,hints,arrows,badges
        resolution 1920 1200
        big_icon_size 256
        small_icon_size 96
        banner scale
        
        # Dual-boot z Windows
        scanfor manual,external,optical
      '';
    };
  };
  
  # Plymouth boot splash
  boot.plymouth.enable = true;
}
