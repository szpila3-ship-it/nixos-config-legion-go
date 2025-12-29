# 🎉 Wprowadzone zmiany - Sugestie 1, 2, 5, 6, 13, 14, 15, 17

## ✅ Lista wprowadzonych ulepszeń:

### 🖥️ Sugestia 1: DDC/CI - Kontrola zewnętrznych monitorów

**Plik:** `system.nix` + `docking.nix`

**Co zostało dodane:**
```nix
# W system.nix - grupa użytkownika
users.users.draxmen.extraGroups = [ 
  # ... existing ...
  "i2c"  # DDC/CI kontrola zewnętrznych monitorów
];

# W docking.nix - udev rules
KERNEL=="i2c-[0-9]*", GROUP="i2c", MODE="0660"
```

**Co to daje:**
- 🎮 Kontrola jasności zewnętrznego monitora bez sudo
- ⚡ Szybkie przełączanie źródeł wejścia (HDMI/DP)
- 🔧 `ddcutil` działa bezpośrednio

**Jak używać:**
```bash
# Lista możliwości monitora
ddcutil capabilities

# Zmiana jasności
ddcutil setvcp 10 70    # Ustaw jasność na 70%

# Zmiana input source
ddcutil setvcp 60 0x0f  # HDMI-1
ddcutil setvcp 60 0x10  # DisplayPort-1
```

---

### 🛡️ Sugestia 2: Earlyoom - Out Of Memory Killer

**Plik:** `system.nix`

**Co zostało dodane:**
```nix
services.earlyoom = {
  enable = true;
  freeMemThreshold = 5;     # Reakcja gdy <5% wolnego RAM
  freeSwapThreshold = 5;    # Reakcja gdy <5% wolnego SWAP/ZRAM
};
```

**Co to daje:**
- 💥 System nie zamraża się gdy kończy się RAM
- 🎮 Zabija "żarłoczne" procesy zamiast lockować system
- 🔒 Szczególnie ważne podczas gaming (memory leaks w grach)

**Jak to działa:**
- Gdy RAM < 5%, earlyoom zabija proces zużywający najwięcej pamięci
- Najpierw próbuje zabić procesy użytkownika (nie systemowe)
- System pozostaje responsywny nawet przy wysokim obciążeniu RAM

**Monitoring:**
```bash
# Status earlyoom
systemctl status earlyoom

# Logi
journalctl -u earlyoom -f
```

---

### 🖼️ Sugestia 5: Wayland Screen Sharing

**Plik:** `desktop.nix`

**Co zostało dodane:**
```nix
xdg.portal = {
  enable = true;
  extraPortals = with pkgs; [
    xdg-desktop-portal-kde      # Backend dla KDE Plasma
    xdg-desktop-portal-gtk      # Fallback dla aplikacji GTK
  ];
  config.common.default = "kde";
};
```

**Co to daje:**
- 📹 Screen sharing w Discord (video/streaming)
- 🎥 OBS Studio - capture ekranu na Wayland
- 💬 Zoom, Teams, Google Meet - udostępnianie ekranu
- 🎮 Game capture dla streamingu

**Wspierane aplikacje:**
- Discord (screen sharing + camera)
- OBS Studio
- Zoom, Microsoft Teams
- Google Meet, Slack
- Wszystkie aplikacje używające PipeWire

---

### 📦 Sugestia 6: Git Backup dla konfiguracji

**Plik:** `setup-nixos-git-backup.sh` (nowy skrypt)

**Co zostało dodane:**
Kompletny skrypt do automatyzacji Git backup w `/etc/nixos`

**Jak używać:**

1. **Setup (jednorazowo):**
```bash
sudo bash setup-nixos-git-backup.sh
```

2. **Przy każdej zmianie config:**
```bash
# Po edycji plików
sudo nixos-rebuild switch

# Commit zmian
cd /etc/nixos
sudo git add -A
sudo git commit -m "Dodano KDE Connect i Syncthing"
```

3. **Opcjonalnie: Push do GitHub/GitLab**
```bash
# Stwórz prywatne repo na GitHub
# Potem:
cd /etc/nixos
sudo git remote add origin https://github.com/TWOJ_USERNAME/nixos-config.git
sudo git push -u origin main
```

**Zalety:**
- 📜 Pełna historia zmian konfiguracji
- ⏮️ Łatwy rollback do poprzednich wersji
- ☁️ Backup w chmurze (opcjonalnie)
- 🔄 Możliwość klonowania na inny system

**Przydatne aliasy (dodaj do ~/.bashrc):**
```bash
# Szybki commit
alias nixos-commit='cd /etc/nixos && sudo git add -A && sudo git commit'

# Historia
alias nixos-log='cd /etc/nixos && sudo git log --oneline'

# Użycie:
nixos-commit -m "Włączono Samba"
nixos-log
```

---

### 🌐 Sugestia 13: Avahi (mDNS)

**Plik:** `networking.nix`

**Co zostało dodane:**
```nix
services.avahi = {
  enable = true;
  nssmdns4 = true;
  openFirewall = true;
};
```

**Co to daje:**
- 🖨️ Automatyczne wykrywanie drukarek sieciowych
- 📱 Wykrywanie Chromecast, Apple TV
- 🔊 Airplay, DLNA urządzenia
- 💻 Dostęp do innych komputerów przez `nazwa.local`

**Przykłady użycia:**
```bash
# Ping innego komputera w sieci lokalnej
ping laptop.local

# SSH bez IP
ssh user@desktop.local

# Avahi browse - lista urządzeń
avahi-browse -a
```

---

### 📁 Sugestia 14: Samba - Windows File Sharing

**Plik:** `networking.nix`

**Co zostało dodane:**
```nix
services.samba = {
  enable = true;
  openFirewall = true;
  settings = {
    # Konfiguracja shareów
    "draxmen-home" = {
      path = "/home/draxmen";
      # ... bezpieczne ustawienia
    };
  };
};

services.samba-wsdd.enable = true;  # Wykrywanie w Windows
```

**Co to daje:**
- 🪟 Dostęp do plików z Windows przez sieć
- 📂 Legion Go widoczny w "Network" w Windows
- ⚡ Szybki transfer plików między urządzeniami
- 🔒 Zabezpieczone hasłem

**Setup (jednorazowo):**
```bash
# Ustaw hasło Samba dla użytkownika
sudo smbpasswd -a draxmen
# Wpisz hasło (może być inne niż hasło systemu)
```

**Jak połączyć z Windows:**
1. Otwórz Explorer
2. W pasku adresu: `\\legion-go\draxmen-home`
3. Zaloguj się: `draxmen` + hasło z smbpasswd
4. Możesz zmapować jako dysk sieciowy (np. Z:)

**Jak połączyć z innego Linuxa:**
```bash
# Dolphin / Nautilus
smb://legion-go/draxmen-home

# CLI mount
sudo mount -t cifs //legion-go/draxmen-home /mnt/legion -o username=draxmen
```

---

### 🔌 Sugestia 15: xdg-desktop-portal (już włączone)

**Status:** ✅ Połączone z sugestią #5 (Wayland Screen Sharing)

Zobacz sekcję "Sugestia 5" powyżej.

---

### 🎮 Sugestia 17: Dodatkowe przydatne pakiety

**Plik:** `packages.nix`

**Dodane pakiety - Gaming:**
- `steamtinkerlaunch` - Zaawansowane modding dla gier Steam
  - ProtonFixes
  - ReShade integration
  - Custom launch options per-game

**Dodane pakiety - Network:**
- `iperf3` - Test prędkości sieci lokalnej (benchmark LAN)
- `mtr` - Traceroute + ping combo (diagnoza połączeń)

**Dodane pakiety - Desktop Utilities:**
- `kdePackages.kdeconnect-kde` - Integracja telefon ↔ desktop
  - Powiadomienia na desktop
  - Udostępnianie plików
  - Pilot od komputera (mysz/klawiatura)
  - SMS z komputera
  
- `syncthing` - Synchronizacja plików między urządzeniami
  - P2P sync (bez chmury)
  - Continuous backup
  - Wieloplatformowe (Windows/Linux/Android)

**Jak używać:**

**KDE Connect:**
```bash
# Uruchom na telefonie aplikację KDE Connect
# Na desktop automatycznie wykryje telefon
# Spaaruj przez kod QR lub manualnie

# Wysłanie pliku do telefonu
kdeconnect-cli --share /path/to/file

# Wysłanie SMS
kdeconnect-cli --send-sms "treść wiadomości" --destination +48123456789
```

**Syncthing:**
```bash
# Start
systemctl --user start syncthing

# Autostart
systemctl --user enable syncthing

# Web UI
http://localhost:8384

# Dodaj foldery do synchronizacji w Web UI
```

**iperf3 (test sieci LAN):**
```bash
# Na serwerze (np. PC desktop)
iperf3 -s

# Na kliencie (Legion Go)
iperf3 -c 192.168.1.100   # IP serwera

# Test WiFi vs Ethernet
```

**mtr (diagnoza sieci):**
```bash
# Lepszy traceroute
mtr google.com

# Eksport do raportu
mtr --report google.com > network-test.txt
```

---

## 📋 Kompletny checklist zmian:

- ✅ **system.nix**
  - Dodano grupę `i2c` dla użytkownika
  - Włączono `earlyoom` z progami 5%

- ✅ **desktop.nix**
  - Dodano `xdg.portal` dla screen sharing

- ✅ **docking.nix**
  - Dodano udev rules dla DDC/CI (i2c devices)

- ✅ **networking.nix**
  - Włączono `avahi` (mDNS)
  - Skonfigurowano `samba` z sharingiem home
  - Dodano `samba-wsdd` dla Windows discovery

- ✅ **packages.nix**
  - Dodano `steamtinkerlaunch`
  - Dodano `iperf3`, `mtr`
  - Dodano `kdePackages.kdeconnect-kde`
  - Dodano `syncthing`

- ✅ **setup-nixos-git-backup.sh** (nowy)
  - Kompletny skrypt do Git backup

---

## 🚀 Wdrożenie - Krok po kroku:

### 1. Backup starej konfiguracji
```bash
sudo cp -r /etc/nixos /etc/nixos.backup-$(date +%Y%m%d)
```

### 2. Zastąp pliki nowymi wersjami
```bash
# Skopiuj wszystkie pliki .nix do /etc/nixos/modules/
sudo cp system.nix /etc/nixos/modules/
sudo cp desktop.nix /etc/nixos/modules/
sudo cp docking.nix /etc/nixos/modules/
sudo cp networking.nix /etc/nixos/modules/
sudo cp packages.nix /etc/nixos/modules/
```

### 3. Test rebuild
```bash
sudo nixos-rebuild test
```

### 4. Jeśli wszystko działa - zastosuj
```bash
sudo nixos-rebuild switch
```

### 5. Setup Git backup
```bash
sudo bash setup-nixos-git-backup.sh
```

### 6. Po restarcie - Samba setup
```bash
# Ustaw hasło Samba
sudo smbpasswd -a draxmen

# Test z Windows:
# \\legion-go\draxmen-home
```

### 7. Opcjonalnie - włącz Syncthing
```bash
systemctl --user enable --now syncthing
# Otwórz http://localhost:8384
```

---

## ⚠️ Ważne uwagi:

### Samba - Bezpieczeństwo
- Share jest dostępny tylko w sieci lokalnej (`hosts allow = 192.168.`)
- Wymaga hasła (`guest ok = no`)
- Pliki mają bezpieczne uprawnienia (644/755)

### KDE Connect
- Wymaga sparowania telefonu (kod QR lub PIN)
- Firewall jest automatycznie konfigurowany
- Telefon i komputer muszą być w tej samej sieci

### DDC/CI
- Po pierwszym uruchomieniu wyloguj się i zaloguj ponownie
- Sprawdź czy monitor obsługuje DDC/CI: `ddcutil detect`
- Niektóre monitory wymagają włączenia DDC/CI w OSD

### Earlyoom
- Może zabić proces gry jeśli ta ma memory leak
- Monitoruj przez: `journalctl -u earlyoom -f`
- Jeśli zbyt agresywne, zwiększ threshold do 10%

---

## 🎯 Co dalej?

### Rekomendowane testy:

1. **DDC/CI:**
   ```bash
   ddcutil detect
   ddcutil getvcp 10   # Odczyt jasności
   ```

2. **Screen Sharing:**
   - Otwórz Discord
   - Udostępnij ekran w voice channel
   - Sprawdź czy działa

3. **Samba:**
   - Z Windows: `\\legion-go\draxmen-home`
   - Powinien poprosić o login

4. **Avahi:**
   ```bash
   ping legion-go.local   # Z innego komputera
   avahi-browse -a        # Lista urządzeń
   ```

5. **KDE Connect:**
   - Zainstaluj na telefonie
   - Sparuj urządzenia
   - Test wysyłki pliku

6. **Git Backup:**
   ```bash
   cd /etc/nixos
   sudo git log
   ```

---

## 📊 Podsumowanie:

**Wprowadzono: 8 sugestii**
- ✅ 1: DDC/CI - kontrola monitorów
- ✅ 2: Earlyoom - OOM killer
- ✅ 5: Wayland screen sharing
- ✅ 6: Git backup automation
- ✅ 13: Avahi - mDNS
- ✅ 14: Samba - file sharing
- ✅ 15: xdg-desktop-portal (z #5)
- ✅ 17: Dodatkowe pakiety

**Nowe możliwości:**
- 🖥️ Kontrola jasności zewnętrznych monitorów
- 🛡️ System nie zamraża się przy pełnym RAM
- 📹 Screen sharing na Wayland
- 📦 Automatyczny backup konfiguracji
- 🌐 Lepsze wykrywanie urządzeń w sieci
- 📁 Udostępnianie plików dla Windows
- 📱 Integracja z telefonem
- 🔄 Sync plików między urządzeniami

**Bezpieczeństwo:**
- Git backup może zawierać hasła - używaj prywatnego repo!
- Samba jest dostępna tylko w LAN
- KDE Connect wymaga sparowania
