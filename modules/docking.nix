{ config, pkgs, ... }:

{

  # === AUTO-MONTOWANIE DYSKÓW ===
  services.udisks2.enable = true;
  services.gvfs.enable = true;
  
  # === NTFS SUPPORT - FIX DLA DOCDYSK ===
  boot.supportedFilesystems = [ "ntfs" ];
  
  # KRYTYCZNE: Wyłącz buggy kernel driver ntfs3
  boot.blacklistedKernelModules = [ "ntfs3" ];
  
  # Wymuś ntfs-3g w udisks2
  environment.etc."udisks2/mount_options.conf".text = ''
    [defaults]
    ntfs_defaults=uid=1000,gid=100,dmask=022,fmask=133
    ntfs_allow=uid=$UID,gid=$GID,umask,dmask,fmask,locale,nls,utf8,shortname,windows_names
  '';

  # === UDEV RULES - AUTO-CHOWN PO MONTOWANIU ===
  services.udev.extraRules = ''
    # Automatycznie zmień właściciela zamontowanych dysków USB na draxmen
    ACTION=="add", SUBSYSTEM=="block", ENV{ID_FS_USAGE}=="filesystem", RUN+="${pkgs.bash}/bin/bash -c 'sleep 2 && chown -R 1000:100 /run/media/draxmen/*'"
  '';

}
