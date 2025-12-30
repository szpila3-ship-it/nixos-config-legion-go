{ pkgs, lib, ... }:

{
  home.stateVersion = "24.05";
  xdg.enable = true;

  home.activation.profileMode =
    lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      if [ -f /run/nixos-profile-mode ]; then
        cat /run/nixos-profile-mode > "$HOME/.profile-mode"
      else
        echo handheld > "$HOME/.profile-mode"
      fi
    '';

  home.packages = with pkgs; [
    vscodium
    signal-desktop
    telegram-desktop
    fastfetch
    google-chrome
  ];

  programs.bash.enable = true;
  programs.bash.bashrcExtra = ''
    if grep -q docked "$HOME/.profile-mode"; then
      fastfetch
    fi
  '';

  xdg.configFile."autostart/signal-docked.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=Signal (Docked)
    Exec=sh -c 'grep -q docked ~/.profile-mode && signal-desktop'
    X-GNOME-Autostart-enabled=true
  '';

  xdg.configFile."autostart/telegram-docked.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=Telegram (Docked)
    Exec=sh -c 'grep -q docked ~/.profile-mode && telegram-desktop'
    X-GNOME-Autostart-enabled=true
  '';

  xdg.configFile."applications/vscodium-docked.desktop".text = ''
  [Desktop Entry]
  Type=Application
  Name=VSCodium (Docked)
  Exec=sh -c 'grep -q docked ~/.profile-mode && codium'
  Icon=vscodium
  Categories=Development;
'';

}
