{ config, lib, ... }:

lib.mkMerge [

  # =========================================
  # PROFILE DETECT ON BOOT (ALWAYS)
  # =========================================
  {
    systemd.services.profile-detect-on-boot = {
      description = "Detect docked mode on boot (DP only)";
      wantedBy = [ "multi-user.target" ];
      serviceConfig = {
        Type = "oneshot";
        ExecStart = ''
          /bin/sh -c '
            if ls /sys/class/drm/card*-DP-*/status 2>/dev/null \
              | xargs cat | grep -q connected; then
              echo docked > /run/nixos-profile-mode
            else
              echo handheld > /run/nixos-profile-mode
            fi
          '
        '';
      };
    };
  }

  # =========================================
  # DOCK-ONLY CONFIG
  # =========================================
  (lib.mkIf (
    builtins.pathExists "/run/nixos-profile-mode"
    && builtins.readFile "/run/nixos-profile-mode" == "docked\n"
  ) {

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
      # Monitor connected → docked
      ACTION=="change", SUBSYSTEM=="drm", ENV{HOTPLUG}=="1", \
        RUN+="/run/current-system/sw/bin/systemctl start set-profile-docked.service"

      # Monitor disconnected → handheld
      ACTION=="change", SUBSYSTEM=="drm", ENV{HOTPLUG}=="0", \
        RUN+="/run/current-system/sw/bin/systemctl start set-profile-handheld.service"
    '';
  })
]
