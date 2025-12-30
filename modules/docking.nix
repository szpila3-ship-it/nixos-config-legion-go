{ config, lib, ... }:

lib.mkIf (builtins.pathExists "/run/nixos-profile-mode"
       && builtins.readFile "/run/nixos-profile-mode" == "docked\n") {

  services.udisks2.enable = true;
  services.gvfs.enable = true;

  boot.supportedFilesystems = [ "ntfs" ];
  boot.blacklistedKernelModules = [ "ntfs3" ];

  environment.etc."udisks2/mount_options.conf".text = ''
    [defaults]
    ntfs_defaults=uid=1000,gid=100,dmask=022,fmask=133
    ntfs_allow=uid=$UID,gid=$GID,umask,dmask,fmask,locale,nls,utf8,shortname,windows_names
  '';

  services.udev.extraRules = ''
    # === AUTO PROFILE SWITCH (HDMI / DP) ===

    # Monitor connected → docked
    ACTION=="change", SUBSYSTEM=="drm", ENV{HOTPLUG}=="1", \
      RUN+="/run/current-system/sw/bin/systemctl start set-profile-docked.service"

    # Monitor disconnected → handheld
    ACTION=="change", SUBSYSTEM=="drm", ENV{HOTPLUG}=="0", \
      RUN+="/run/current-system/sw/bin/systemctl start set-profile-handheld.service"
  '';
}
