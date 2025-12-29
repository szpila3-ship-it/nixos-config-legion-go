{ config, pkgs, ... }:

{
  # ═══════════════════════════════════════════════════════════════════════════
  # DOCKING.NIX - Konfiguracja dla dockingu i zewnętrznych dysków
  # ═══════════════════════════════════════════════════════════════════════════
  # Auto-montowanie dysków USB, obsługa NTFS, uprawnienia dostępu.
  # Przygotowanie systemu do pracy z zewnętrznymi urządzeniami po zadokowaniu.
  # ═══════════════════════════════════════════════════════════════════════════

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ AUTO-MONTOWANIE DYSKÓW                                              │
  # └─────────────────────────────────────────────────────────────────────┘
  # Automatyczne montowanie dysków USB/zewnętrznych przez system
  
  services.udisks2.enable = true;     # Daemon zarządzania dyskami
  services.gvfs.enable = true;        # Virtual filesystem (integracja z KDE)

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ NTFS SUPPORT - Fix dla zewnętrznych dysków Windows                 │
  # └─────────────────────────────────────────────────────────────────────┘
  # Kernel NTFS3 driver ma bugi z uprawnieniami, używamy ntfs-3g (FUSE)
  
  boot.supportedFilesystems = [ "ntfs" ];
  
  # KRYTYCZNE: Wyłącz buggy kernel driver ntfs3
  # Powoduje problemy z zapisem i uprawnieniami
  boot.blacklistedKernelModules = [ "ntfs3" ];
  
  # Wymuś użycie ntfs-3g w udisks2 z poprawnymi uprawnieniami
  environment.etc."udisks2/mount_options.conf".text = ''
    [defaults]
    # uid=1000 (draxmen), gid=100 (users)
    ntfs_defaults=uid=1000,gid=100,dmask=022,fmask=133
    ntfs_allow=uid=$UID,gid=$GID,umask,dmask,fmask,locale,nls,utf8,shortname,windows_names
  '';

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ UDEV RULES - Automatyczne uprawnienia po montowaniu                │
  # └─────────────────────────────────────────────────────────────────────┘
  # Dodatkowe zabezpieczenie: zmiana właściciela na draxmen po montowaniu
  
  services.udev.extraRules = ''
    # Automatycznie zmień właściciela zamontowanych dysków USB na draxmen
    # ACTION=add gdy dysk jest podłączony
    # Czeka 2s na montowanie, potem chown -R
    ACTION=="add", SUBSYSTEM=="block", ENV{ID_FS_USAGE}=="filesystem", RUN+="${pkgs.bash}/bin/bash -c 'sleep 2 && chown -R 1000:100 /run/media/draxmen/*'"
    
    # DDC/CI - Kontrola jasności zewnętrznych monitorów bez sudo
    # Pozwala ddcutil działać dla użytkownika w grupie i2c
    KERNEL=="i2c-[0-9]*", GROUP="i2c", MODE="0660"
  '';

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ PAKIETY                                                             │
  # └─────────────────────────────────────────────────────────────────────┘
  # UWAGA: Wszystkie pakiety zostały przeniesione do modules/packages.nix
  # Tam znajdziesz: ntfs3g, usbutils, pciutils, smartmontools, iftop, speedtest-cli
}
