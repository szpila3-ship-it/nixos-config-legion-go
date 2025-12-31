{ config, pkgs, lib, myProfiles, ... }:

{
  home.username = "draxmen";
  home.homeDirectory = "/home/draxmen";

  # === WERSJA HOME MANAGER ===
  home.stateVersion = "24.05";



  # === PAKIETY UŻYTKOWNIKA ===
  home.packages = with pkgs; [
    vscodium
    signal-desktop
    telegram-desktop


     # ============================================================
    # PODSTAWOWE NARZĘDZIA
    # ============================================================
    vim
    nano
    wget
    tealdeer
    htop
    ripgrep
    tree
    fastfetch

    # ============================================================
    # PRZEGLĄDARKI
    # ============================================================
    google-chrome

    # ============================================================
    # ARCHIWA / KOMPRESJA
    # ============================================================
    unzip zip unrar unar p7zip gzip bzip2 xz

    # ============================================================
    # SPELLCHECK – PL
    # ============================================================
    hunspell
    hunspellDicts.pl-pl

    # ============================================================
    # KLAWIATURA EKRANOWA (Wayland)
    # ============================================================
    maliit-framework
    maliit-keyboard
    ibus
    ibus-engines.table

    # ============================================================
    # DEV / EDYTORY
    # ============================================================
    poedit
    kdePackages.kate

    # ============================================================
    # IKONY / WYGLĄD
    # ============================================================
    gnome.adwaita-icon-theme
    papirus-icon-theme

    # ============================================================
    # AUDIO / PIPEWIRE
    # ============================================================
    pavucontrol
    helvum
    qpwgraph

    # ============================================================
    # SIEĆ / TORRENT
    # ============================================================
    qbittorrent
    iftop
    speedtest-cli

    # ============================================================
    # KOMUNIKATORY
    # ============================================================
    discord

    # ============================================================
    # KDE / MULTIMEDIA
    # ============================================================
    kdePackages.kdenlive
    avidemux
    haruna
    kdePackages.plasma-browser-integration

    # ============================================================
    # ZDALNY DOSTĘP / DIAG
    # ============================================================
    rustdesk
    qdirstat
    mesa-demos
    powertop
    radeontop

    # ============================================================
    # DOCK / JASNOŚĆ / DISPLAY
    # ============================================================
    ddcutil
    brightnessctl
    wdisplays

    # ============================================================
    # LEGION GO / INPUT
    # ============================================================
    antimicrox
    xorg.xinput

    # ============================================================
    # CZCIONKI
    # ============================================================
    google-fonts

    # ============================================================
    # GAMING / LAUNCHERY
    # ============================================================
    lutris
    heroic
    bottles

    # ============================================================
    # GAMING / TOOLS
    # ============================================================
    mangohud
    goverlay
    protonup-qt
    protontricks
    winetricks
    gamescope

    # ============================================================
    # SYSTEMY PLIKÓW
    # ============================================================
    ntfs3g

  ];

  # === PROGRAMY ===
  programs.git = {
    enable = true;
    userName = "draxmen";
    userEmail = "draxmen@example.com";
  };

  programs.bash = {
    enable = true;
    enableCompletion = true;
  };

  programs.firefox = {
    enable = true;
  };

  programs.bash.bashrcExtra = ''
  [ -f "$HOME/.config/secrets/openai-key" ] && source "$HOME/.config/secrets/openai-key"
'';


  # === XDG ===
  xdg.enable = true;

  systemd.user.services.maliit-server = lib.mkIf myProfiles.handheld.enable {
  Unit = {
    Description = "Maliit virtual keyboard";
    After = [ "graphical-session.target" ];
    PartOf = [ "graphical-session.target" ];
  };

  Service = {
    ExecStart = "${pkgs.maliit-framework}/bin/maliit-server";
    Restart = "on-failure";
    Environment = "MALIIT_DISABLE_HW_KEYBOARD=1";
  };

  Install = {
    WantedBy = [ "graphical-session.target" ];
  };
};


}
