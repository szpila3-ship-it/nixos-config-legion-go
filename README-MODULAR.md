# Legion Go - Konfiguracja Modularna NixOS

## 📁 Struktura

```
/etc/nixos/
├── configuration.nix          # Główny plik (tylko importy)
├── hardware-configuration.nix # Hardware (NIE ZMIENIAJ - auto-generated)
└── modules/
    ├── packages.nix          # ⭐ WSZYSTKIE pakiety (NOWE!)
    ├── system.nix            # System, kernel, użytkownik, earlyoom
    ├── desktop.nix           # KDE, audio, bluetooth, screen sharing
    ├── gaming.nix            # Steam, GameScope, TLP, firewall
    ├── handheld.nix          # Handheld Daemon, kontrolery Legion Go
    ├── docking.nix           # Dyski USB, NTFS, DDC/CI
    └── networking.nix        # Sieć, Avahi, Samba
```

---

## 🆕 Co nowego w tej wersji?

### ✨ Nowa struktura pakietów
- **Wszystkie pakiety** przeniesione do `packages.nix`
- Pozostałe moduły zawierają tylko **konfigurację**
- Łatwiejsze zarządzanie i przejrzystość

### 🎯 Nowe funkcje

1. **Earlyoom** (`system.nix`)
   - Zabija procesy gdy kończy się RAM
   - Zapobiega zamrożeniu systemu

2. **DDC/CI** (`docking.nix` + `system.nix`)
   - Kontrola jasności zewnętrznych monitorów
   - Grupa `i2c` dla użytkownika
   - `ddcutil` bez sudo

3. **Wayland Screen Sharing** (`desktop.nix`)
   - xdg-desktop-portal dla KDE
   - Discord, OBS, Zoom - screen sharing działa

4. **Avahi - mDNS** (`networking.nix`)
   - Wykrywanie urządzeń przez `nazwa.local`
   - Drukarki, Chromecast, etc.

5. **Samba - File Sharing** (`networking.nix`)
   - Udostępnianie plików dla Windows
   - `\\legion-go\draxmen-home`

6. **Nowe pakiety** (`packages.nix`)
   - steamtinkerlaunch, iperf3, mtr
   - kdeconnect-kde, syncthing

7. **Git Backup**
   - Skrypt `setup-nixos-git-backup.sh`
   - Automatyzacja backupu konfiguracji

---

## 🚀 Instalacja

### Kompletna instalacja z nową konfiguracją:

```bash
# 1. Backup starej konfiguracji
sudo cp -r /etc/nixos /etc/nixos.backup-$(date +%Y%m%d)

# 2. Skopiuj nowe pliki
sudo cp configuration.nix /etc/nixos/
sudo cp *.nix /etc/nixos/modules/

# 3. Test rebuild (sprawdza czy config jest poprawny)
sudo nixos-rebuild test

# 4. Jeśli test OK - zastosuj zmiany
sudo nixos-rebuild switch

# 5. Po restarcie - Samba setup
sudo smbpasswd -a draxmen    # Ustaw hasło dla file sharingu

# 6. Opcjonalnie - Git backup
sudo bash setup-nixos-git-backup.sh
```

---

## ⚙️ Zarządzanie modułami

### Wyłącz moduł

Edytuj `/etc/nixos/configuration.nix`:

```nix
imports = [
  ./hardware-configuration.nix
  ./modules/system.nix
  ./modules/packages.nix
  ./modules/desktop.nix
  ./modules/gaming.nix
  ./modules/handheld.nix
  # ./modules/docking.nix      # <-- WYŁĄCZONE (zakomentowane)
  ./modules/networking.nix
];
```

Potem:
```bash
sudo nixos-rebuild switch
```

### Dodaj własny moduł

Przykład: moduł dla development

```bash
sudo nano /etc/nixos/modules/development.nix
```

```nix
{ config, pkgs, ... }:

{
  # ═══════════════════════════════════════════════════════════════════════
  # DEVELOPMENT.NIX - Narzędzia deweloperskie
  # ═══════════════════════════════════════════════════════════════════════

  environment.systemPackages = with pkgs; [
    # IDE i edytory
    jetbrains.pycharm-community
    
    # Języki programowania
    nodejs_20
    python311
    rustc
    cargo
    
    # Narzędzia
    docker-compose
    postman
  ];

  # Docker
  virtualisation.docker.enable = true;
  users.users.draxmen.extraGroups = [ "docker" ];
}
```

Dodaj do `configuration.nix`:
```nix
imports = [
  # ... existing ...
  ./modules/development.nix    # <-- NOWY MODUŁ
];
```

Rebuild:
```bash
sudo nixos-rebuild switch
```

---

## 📝 Szczegółowy opis modułów

### 📦 packages.nix
**Wszystkie pakiety systemowe (150+ pakietów)**

16 kategorii:
- Podstawowe narzędzia (vim, git, htop)
- Archiwizacja (zip, unrar, p7zip)
- Przeglądarki (firefox, chrome)
- KDE Plasma (kate, dconf-editor)
- Klawiatura ekranowa (maliit)
- Multimedia (kdenlive, haruna)
- Audio (pavucontrol, qpwgraph)
- Gaming - Launchery (lutris, heroic, bottles)
- Gaming - Narzędzia (gamescope, mangohud)
- Gaming - Emulatory (retroarch, dolphin, pcsx2)
- Handheld - Monitoring (radeontop, lm_sensors)
- Handheld - Input (antimicrox, brightnessctl)
- Docking - Dyski (ntfs3g, usbutils)
- Network tools (iperf3, mtr, speedtest-cli)
- Komunikatory (discord, signal, telegram)
- Desktop utilities (kdeconnect, syncthing)
- Czcionki (noto, fira-code, google-fonts)

**Zobacz:** `README-PACKAGES.md` dla pełnej listy

---

### 🖥️ system.nix
**Fundament systemu**

- **Unfree packages**: Steam, Discord, Chrome
- **Bootloader**: systemd-boot + EFI
- **Kernel**: Linux Zen (gaming optimized)
  - amdgpu ppfeaturemask, amd_pstate
- **Power management**: schedutil governor
- **Optymalizacje**: vm.swappiness=10, cache_pressure=50
- **Locale**: PL, Europe/Warsaw
- **Użytkownik**: draxmen
  - Grupy: networkmanager, wheel, video, audio, input, **i2c** (NOWE)
- **Zram swap**: 50% RAM (8GB skompresowany)
- **Earlyoom** (NOWE): OOM killer (5% threshold)
- **Nix settings**: flakes, auto-optimise
- **Garbage collection**: weekly, 7 days

---

### 🖥️ desktop.nix
**Środowisko graficzne KDE Plasma**

- **XServer**: amdgpu driver, layout PL
- **Display Manager**: SDDM (Wayland)
  - Auto-login dla draxmen
- **Desktop**: KDE Plasma 6
- **Input devices**: 
  - Touchscreen (libinput)
  - Natural scrolling, tap-to-click
- **Audio**: PipeWire
  - ALSA, PulseAudio compatibility
  - 32-bit support dla gier
- **Bluetooth**: Auto-start
- **High DPI**: 2x scaling
  - GDK_SCALE=2
  - QT_AUTO_SCREEN_SCALE_FACTOR=1
- **KDE Session**: Auto-restore
- **Maliit keyboard**: Autostart systemd service
- **XDG Portal** (NOWE): Screen sharing
  - xdg-desktop-portal-kde
  - xdg-desktop-portal-gtk (fallback)
- **Fonts**: Separate fonts.packages section

---

### 🎮 gaming.nix
**Konfiguracja gaming**

- **GPU**: AMD OpenGL/Vulkan
  - 32-bit support (Steam, Wine)
- **GameMode**: Auto-optimization podczas gry
- **Steam**: 
  - Remote Play (firewall)
  - GameScope session
- **GameScope**: 
  - Mikrokompozytor
  - capSysNice dla RT priority
- **Security**: unprivileged user namespaces (Bottles fix)
- **TLP**: Power profiles
  - AC: performance, CPU boost ON
  - Battery: powersave, CPU boost OFF
- **Firewall**: Steam Remote Play ports
  - TCP: 3216, 27036, 27037
  - UDP: 3216, 27031, 27036

---

### 🕹️ handheld.nix
**Wsparcie Lenovo Legion Go**

- **Handheld Daemon**: 
  - Natywne kontrolery
  - TDP GUI
  - Fan control
  - Gyro support
- **Udev rules**:
  - Legion Go controllers (17ef)
  - Xbox compatibility mode (045e)
  - Legion Space button

---

### 💾 docking.nix
**Zewnętrzne urządzenia i monitory**

- **Auto-mounting**: udisks2, gvfs
- **NTFS support**:
  - ntfs-3g (reliable)
  - Blacklist buggy ntfs3 kernel driver
  - Mount options dla uprawnień
- **Udev rules**:
  - Auto-chown USB drives
  - **DDC/CI** (NOWE): kontrola monitorów przez i2c

---

### 🌐 networking.nix
**Sieć i optymalizacje**

- **Hostname**: legion-go
- **NetworkManager**: Enable
- **TCP optimizations**:
  - TCP Fast Open
  - BBR congestion control
  - 16MB bufory (max)
- **Avahi** (NOWE): mDNS/Zeroconf
  - Wykrywanie `.local` devices
  - Chromecast, drukarki
- **Samba** (NOWE): Windows file sharing
  - Share: draxmen-home
  - Security: password-protected
  - Restricted to LAN (192.168.*)
- **samba-wsdd** (NOWE): Windows 10/11 discovery

---

## 🔧 Przykłady edycji

### Zmień hostname
`modules/networking.nix`:
```nix
networking.hostName = "moj-legion-go";
```

### Dodaj pakiet
`modules/packages.nix`:
```nix
# ┌─────────────────────────────────────────────────────────────────┐
# │ KOMUNIKATORY                                                    │
# └─────────────────────────────────────────────────────────────────┘

discord
signal-desktop
telegram-desktop
element-desktop         # <-- NOWY: Matrix client
```

### Wyłącz auto-login
`modules/desktop.nix`:
```nix
services.displayManager.autoLogin = {
  enable = false;  # <-- zmień na false
  user = "draxmen";
};
```

### Zmień TDP profile (TLP)
`modules/gaming.nix`:
```nix
services.tlp.settings = {
  # Na zasilaczu: bardziej agresywne (25W)
  CPU_SCALING_GOVERNOR_ON_AC = "performance";
  CPU_BOOST_ON_AC = 1;
  
  # Na baterii: bardziej oszczędne (15W)
  CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
  CPU_BOOST_ON_BAT = 0;
  
  # OPCJONALNIE: Dodaj limity TDP
  # (wymaga ryzenadj lub handheld-daemon)
};
```

### Włącz Docker
`modules/system.nix`:
```nix
# Dodaj na końcu pliku
virtualisation.docker.enable = true;

# I dodaj do grup użytkownika:
users.users.draxmen.extraGroups = [ 
  # ... existing ...
  "docker"
];
```

---

## 🎮 Po instalacji - Quick Start

### 1. Sprawdź status systemów

```bash
# Handheld Daemon
systemctl --user status hhd@draxmen

# Earlyoom
systemctl status earlyoom

# Avahi
systemctl status avahi-daemon

# Samba
systemctl status smbd
```

### 2. Konfiguracja Samba (file sharing)

```bash
# Ustaw hasło Samba
sudo smbpasswd -a draxmen

# Z Windows:
# Otwórz Explorer -> \\legion-go\draxmen-home
# Login: draxmen + hasło
```

### 3. KDE Connect (telefon)

```bash
# Na telefonie: Zainstaluj KDE Connect z Google Play/F-Droid
# Na desktop: Automatycznie wykryje telefon w sieci
# Sparuj przez kod QR lub PIN
```

### 4. Syncthing (sync plików)

```bash
# Start
systemctl --user start syncthing

# Autostart
systemctl --user enable syncthing

# Web UI
firefox http://localhost:8384
```

### 5. DDC/CI (kontrola monitora)

```bash
# Wyloguj się i zaloguj ponownie (dla grupy i2c)

# Wykryj monitor
ddcutil detect

# Zmiana jasności
ddcutil setvcp 10 70    # 70%

# Zmiana input
ddcutil setvcp 60 0x0f  # HDMI-1
```

### 6. Gaming

```bash
# Steam
steam

# Lutris
lutris

# Heroic (Epic/GOG)
heroic

# Bottles (Windows apps)
bottles
```

### 7. Handheld Daemon

```bash
# GUI - naciśnij przycisk Legion
# Lub: http://localhost:5335

# Status
systemctl --user status hhd@draxmen
```

---

## 🔄 Aktualizacja systemu

```bash
# Update channel
sudo nix-channel --update

# Rebuild
sudo nixos-rebuild switch

# Upgrade (nowa wersja NixOS)
sudo nixos-rebuild switch --upgrade

# Git commit (jeśli używasz git backup)
cd /etc/nixos
sudo git add -A
sudo git commit -m "System update $(date +%Y-%m-%d)"
```

---

## 📚 Zalety modularności

### ✅ Czytelność
- Łatwo znaleźć gdzie jest co
- Każdy moduł ma jasny cel
- Pełna dokumentacja w komentarzach

### ✅ Elastyczność
- Włącz/wyłącz funkcje przez imports
- Testuj nowe konfiguracje osobno
- Łatwo eksperymentuj bez ryzyka

### ✅ Łatwiejsze debugowanie
- Problem? Sprawdź konkretny moduł
- Rollback tylko jednego modułu
- Izolacja zmian

### ✅ Współdzielenie
- Udostępnij tylko gaming.nix znajomemu
- Zaimportuj cudzy moduł (np. development.nix)
- Społeczność NixOS modułów

### ✅ Testowanie
- Stwórz testing.nix z eksperymentami
- Import tylko gdy gotowe
- Bezpieczne testy

---

## 🔄 Workflow zarządzania

### Codzienne użycie:
```bash
# 1. Edycja (np. dodanie pakietu)
sudo nano /etc/nixos/modules/packages.nix

# 2. Test
sudo nixos-rebuild test

# 3. Zastosuj (jeśli OK)
sudo nixos-rebuild switch

# 4. Git commit (opcjonalnie)
cd /etc/nixos
sudo git add -A
sudo git commit -m "Dodano pakiet XYZ"
```

### Większe zmiany:
```bash
# 1. Branch w Git
cd /etc/nixos
sudo git checkout -b experiment-feature

# 2. Edycja
sudo nano modules/gaming.nix

# 3. Test rebuild
sudo nixos-rebuild test

# 4. Jeśli działa - merge
sudo git checkout main
sudo git merge experiment-feature

# 5. Finalne zastosowanie
sudo nixos-rebuild switch
```

---

## 🛡️ Bezpieczeństwo i backup

### Git Backup
```bash
# Setup (jednorazowo)
sudo bash setup-nixos-git-backup.sh

# Remote backup (GitHub/GitLab)
cd /etc/nixos
sudo git remote add origin https://github.com/USER/nixos-config.git
sudo git push -u origin main
```

### Rollback w NixOS
```bash
# Lista generacji
sudo nix-env --list-generations --profile /nix/var/nix/profiles/system

# Boot do poprzedniej generacji
sudo nixos-rebuild switch --rollback

# Lub przy restarcie:
# Wybierz starszą generację w bootloaderze
```

### Backup przed dużymi zmianami
```bash
# Backup całego /etc/nixos
sudo cp -r /etc/nixos /etc/nixos.backup-before-big-change

# Test rebuild przed switch
sudo nixos-rebuild test
sudo nixos-rebuild dry-build
```

---

## 📊 Statystyki konfiguracji

**Przed reorganizacją:**
- 4+ plików z pakietami
- ~10 duplikatów
- Brak dokumentacji
- Trudne zarządzanie

**Po reorganizacji:**
- 1 plik z pakietami (`packages.nix`)
- 0 duplikatów
- Pełna dokumentacja (700+ linii komentarzy)
- 16 kategorii pakietów
- 7 modułów konfiguracyjnych
- 8 nowych funkcji
- Git backup automation

---

## 🎯 Rekomendowane kolejne kroki

1. ✅ Wdróż nową konfigurację
2. 🧪 Przetestuj nowe funkcje (screen sharing, samba, kdeconnect)
3. 🔧 Dostosuj do swoich potrzeb
4. 📝 Setup Git backup
5. 🎮 Testuj gaming performance
6. 📱 Połącz telefon przez KDE Connect
7. 🌐 Skonfiguruj Samba dla Windows
8. 🔄 Włącz Syncthing dla backupu

---

## 📚 Dodatkowe zasoby

- 📖 **README-PACKAGES.md** - Szczegóły wszystkich pakietów
- 📖 **HANDHELD-DAEMON.md** - Quick guide dla Legion Go
- 📖 **WPROWADZONE_ZMIANY.md** - Szczegóły nowych funkcji
- 📖 **ANALIZA_I_SUGESTIE.md** - Oryginalna analiza + pozostałe sugestie

- 🌐 NixOS Manual: https://nixos.org/manual/nixos/stable/
- 🔍 Search packages: https://search.nixos.org/packages
- 💬 NixOS Wiki: https://nixos.wiki/
- 🎮 Gaming on NixOS: https://nixos.wiki/wiki/Gaming

---

**Enjoy your modular Legion Go NixOS setup! 🎮✨**
