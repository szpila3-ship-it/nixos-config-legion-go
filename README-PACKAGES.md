# 📦 Konfiguracja NixOS - Uporządkowane pakiety

## 🎯 Co się zmieniło?

Wszystkie pakiety są teraz w **jednym pliku**: `modules/packages.nix`

### Przed:
```
❌ Pakiety rozsiane po system.nix, desktop.nix, gaming.nix, docking.nix
❌ Trudno znaleźć gdzie jest co
❌ Duplikaty (vim, git, htop, powertop pojawia się 2-3 razy!)
❌ Chaos i brak dokumentacji
```

### Teraz:
```
✅ WSZYSTKIE pakiety w modules/packages.nix
✅ Posegregowane na 16 kategorii tematycznych
✅ Każdy pakiet z opisem do czego służy
✅ Zero duplikatów
✅ Łatwo dodawać/usuwać
✅ Nic nie usunięte - wszystko zachowane!
```

---

## 📂 Struktura packages.nix

### 🗂️ 16 Kategorii pakietów:

1. **🔧 Podstawowe narzędzia systemowe**
   - vim, nano, wget, git, htop, btop, rsync, psmisc
   - tealdeer (tldr), fastfetch

2. **📦 Archiwizacja i kompresja**
   - zip, unzip, unrar, p7zip, xz, bzip2, gzip, unar

3. **🌐 Przeglądarki internetowe**
   - firefox
   - google-chrome (z optymalizacjami Wayland)

4. **🖥️ Środowisko graficzne KDE Plasma**
   - kate, plasma-browser-integration
   - kconfig, kservice
   - dconf-editor

5. **⌨️ Klawiatura ekranowa**
   - maliit-keyboard, maliit-framework

6. **🎨 Grafika i multimedia**
   - kdenlive, avidemux, haruna
   - mesa-demos (glxgears)

7. **🔊 Audio**
   - pavucontrol, helvum, qpwgraph

8. **🎮 Gaming - Launchery i kompatybilność**
   - lutris, heroic, bottles, faugus-launcher

9. **🎮 Gaming - Narzędzia i optymalizacja**
   - gamescope, mangohud, goverlay
   - protonup-qt, protontricks, winetricks
   - ryzenadj, steamtinkerlaunch

10. **🎮 Gaming - Emulatory**
    - retroarch, dolphin-emu, pcsx2

11. **🕹️ Handheld - Monitoring i kontrola**
    - radeontop, lm_sensors, acpi, powertop

12. **🕹️ Handheld - Wyświetlacz i input**
    - wdisplays, brightnessctl, antimicrox
    - xorg.xinput

13. **💾 Docking - Dyski i USB**
    - ntfs3g, usbutils, pciutils, smartmontools

14. **🌐 Networking - Monitoring i testy**
    - iftop, speedtest-cli, iperf3, mtr

15. **🖥️ Zdalne zarządzanie**
    - rustdesk

16. **👨‍💻 Narzędzia deweloperskie**
    - vscodium, poedit

17. **💬 Komunikatory**
    - discord, signal-desktop, telegram-desktop

18. **🔧 Narzędzia systemowe i administracja**
    - qdirstat, qbittorrent, ddcutil
    - kdeconnect-kde, syncthing

19. **📝 Sprawdzanie pisowni**
    - hunspell, hunspellDicts.pl-pl

20. **🔤 Czcionki** (systemowe)
    - google-fonts

21. **🎨 Ikony i motywy**
    - adwaita-icon-theme, papirus-icon-theme

### Plus osobna sekcja fonts.packages:
- noto-fonts, noto-fonts-color-emoji
- liberation_ttf, fira-code

---

## 🚀 Jak dodać nowy pakiet?

### Krok 1: Znajdź pakiet w NixPkgs

```bash
# Wyszukaj pakiet
nix-env -qaP | grep nazwa-pakietu

# Lub online
# https://search.nixos.org/packages
```

### Krok 2: Dodaj do odpowiedniej kategorii

```bash
sudo nano /etc/nixos/modules/packages.nix
```

Przykład - dodajemy Blender do sekcji Grafika:

```nix
# ┌─────────────────────────────────────────────────────────────────────┐
# │ GRAFIKA I MULTIMEDIA                                                │
# └─────────────────────────────────────────────────────────────────────┘

kdePackages.kdenlive   # Edytor wideo (nieliniowy)
avidemux               # Prosty edytor wideo
haruna                 # Odtwarzacz wideo (mpv frontend)
mesa-demos             # Testy OpenGL (zawiera glxgears)
blender                # <-- NOWY PAKIET: Modelowanie 3D i animacja
```

### Krok 3: Rebuild

```bash
sudo nixos-rebuild switch
```

### Przykład: Dodawanie wielu pakietów naraz

```nix
# ┌─────────────────────────────────────────────────────────────────────┐
# │ GRAFIKA I MULTIMEDIA                                                │
# └─────────────────────────────────────────────────────────────────────┘

# ... istniejące pakiety ...

# Nowe pakiety do edycji grafiki
gimp                   # Edytor grafiki rastrowej (jak Photoshop)
inkscape               # Edytor grafiki wektorowej (jak Illustrator)
krita                  # Malowanie cyfrowe
darktable              # Obróbka zdjęć RAW
```

---

## 📋 Pozostałe moduły (tylko konfiguracja, bez pakietów)

### system.nix
- ✅ Pakiety Unfree (Steam, Discord, Chrome)
- ✅ Bootloader (systemd-boot)
- ✅ Kernel Zen + parametry AMD
- ✅ Power management (schedutil)
- ✅ Optymalizacje systemowe (vm.swappiness, cache)
- ✅ Locale (PL), strefa czasowa
- ✅ Użytkownik draxmen + grupy (w tym **nowa: i2c**)
- ✅ Zram swap (50% = 8GB)
- ✅ **NOWE: Earlyoom** (OOM killer)
- ✅ Nix settings (flakes, auto-optimise)
- ✅ Garbage collection

### desktop.nix
- ✅ XServer (amdgpu, layout pl)
- ✅ SDDM Display Manager (Wayland)
- ✅ Auto-login
- ✅ KDE Plasma 6
- ✅ Touchscreen (libinput)
- ✅ PipeWire audio
- ✅ Bluetooth
- ✅ High DPI skalowanie (2x)
- ✅ Przywracanie sesji KDE
- ✅ Maliit keyboard autostart
- ✅ **NOWE: xdg-desktop-portal** (screen sharing)
- ✅ Fonts.packages (noto, liberation, fira-code)

### gaming.nix
- ✅ Hardware OpenGL + 32-bit
- ✅ GameMode
- ✅ Steam + Remote Play
- ✅ GameScope + capSysNice
- ✅ Unprivileged user namespaces (fix dla Bottles)
- ✅ TLP (performance on AC, powersave on battery)
- ✅ Firewall (Steam Remote Play porty)

### handheld.nix
- ✅ Handheld Daemon dla Legion Go
- ✅ Udev rules dla kontrolerów
- ✅ Legion Space button
- ✅ Komentarze o power profiles

### docking.nix
- ✅ Auto-montowanie dysków (udisks2, gvfs)
- ✅ NTFS support (ntfs-3g, blacklist ntfs3)
- ✅ Mount options dla NTFS
- ✅ Udev rules dla auto-chown USB
- ✅ **NOWE: DDC/CI udev rules** (kontrola monitorów)

### networking.nix
- ✅ Hostname, NetworkManager
- ✅ Optymalizacje TCP (BBR, bufory)
- ✅ **NOWE: Avahi** (mDNS)
- ✅ **NOWE: Samba** (file sharing dla Windows)
- ✅ **NOWE: samba-wsdd** (Windows discovery)

---

## ✅ Kompletna lista pakietów (alfabetycznie)

### Aplikacje desktop:
- avidemux, dconf-editor, discord, firefox, google-chrome
- haruna, kate, kdenlive, qdirstat, qbittorrent
- rustdesk, signal-desktop, telegram-desktop, vscodium

### Gaming:
- bottles, dolphin-emu, faugus-launcher, gamescope, goverlay
- heroic, lutris, mangohud, pcsx2, protonup-qt, protontricks
- retroarch, ryzenadj, steamtinkerlaunch, winetricks

### KDE / Desktop:
- adwaita-icon-theme, kdePackages.kconfig, kdePackages.kdeconnect-kde
- kdePackages.kservice, kdePackages.plasma-browser-integration
- maliit-framework, maliit-keyboard, papirus-icon-theme

### Multimedia:
- helvum, mesa-demos, pavucontrol, poedit, qpwgraph

### Narzędzia systemowe:
- acpi, antimicrox, brightnessctl, btop, ddcutil, fastfetch
- htop, iftop, iperf3, lm_sensors, mtr, powertop, psmisc
- radeontop, rsync, speedtest-cli, syncthing, tealdeer
- wdisplays, xorg.xinput

### Network / Storage:
- ntfs3g, pciutils, smartmontools, usbutils

### Development:
- git, nano, vim, wget

### Archiwizacja:
- bzip2, gzip, p7zip, unar, unrar, unzip, xz, zip

### Języki / Fonty:
- fira-code, google-fonts, hunspell, hunspellDicts.pl-pl
- liberation_ttf, noto-fonts, noto-fonts-color-emoji

---

## 🆕 Nowe pakiety dodane w ostatniej aktualizacji:

### Gaming:
- ✨ **steamtinkerlaunch** - Zaawansowane modding dla gier Steam
  - ProtonFixes, ReShade, custom launch options

### Network tools:
- ✨ **iperf3** - Test prędkości sieci lokalnej (LAN benchmark)
- ✨ **mtr** - Traceroute + ping combo (diagnoza połączeń)

### Desktop utilities:
- ✨ **kdeconnect-kde** - Integracja telefon ↔ desktop
  - Powiadomienia, pliki, SMS, pilot
- ✨ **syncthing** - Synchronizacja plików P2P
  - Continuous backup bez chmury

---

## 🎯 Instalacja zaktualizowanej konfiguracji

```bash
# 1. Backup
sudo cp -r /etc/nixos /etc/nixos.backup-$(date +%Y%m%d)

# 2. Skopiuj nowe pliki
sudo cp configuration.nix /etc/nixos/
sudo cp packages.nix desktop.nix gaming.nix system.nix /etc/nixos/modules/
sudo cp handheld.nix docking.nix networking.nix /etc/nixos/modules/

# 3. Test rebuild
sudo nixos-rebuild test

# 4. Jeśli działa - zastosuj
sudo nixos-rebuild switch

# 5. Setup Git backup (opcjonalnie)
sudo bash setup-nixos-git-backup.sh
```

---

## 🔍 Szybkie wyszukiwanie pakietów

### Według kategorii:

```bash
# Gaming
grep -A 20 "GAMING" /etc/nixos/modules/packages.nix

# Komunikatory
grep -A 10 "KOMUNIKATORY" /etc/nixos/modules/packages.nix

# Wszystkie kategorie
grep "│ " /etc/nixos/modules/packages.nix
```

### Według nazwy:

```bash
# Czy mam zainstalowany Discord?
grep discord /etc/nixos/modules/packages.nix

# Wszystkie pakiety KDE
grep kde /etc/nixos/modules/packages.nix
```

---

## 💡 Porady

### 1. Dodawanie wielu pakietów naraz
Edytuj `packages.nix`, dodaj kilka pakietów, potem jeden rebuild.

### 2. Komentowanie pakietów (zamiast usuwania)
```nix
# discord              # Wyłączone - nie używam
```

### 3. Testowanie przed finalnym rebuild
```bash
sudo nixos-rebuild dry-build
```

### 4. Sprawdzenie co zostanie zainstalowane
```bash
nix-store -q --references /run/current-system | grep -v "^/nix"
```

### 5. Lista zainstalowanych pakietów
```bash
nix-env -q
```

---

## 📚 Dodatkowe zasoby

- 🔍 Search packages: https://search.nixos.org/packages
- 📖 NixOS Manual: https://nixos.org/manual/nixos/stable/
- 💬 NixOS Wiki: https://nixos.wiki/
- 🎮 Gaming on NixOS: https://nixos.wiki/wiki/Gaming

---

## 🎉 Podsumowanie

**Wszystko działa identycznie jak wcześniej**, tylko:
- ✅ Lepiej zorganizowane
- ✅ Pełna dokumentacja
- ✅ Zero duplikatów
- ✅ Łatwiejsze zarządzanie
- ✅ Nowe funkcje (Earlyoom, Screen Sharing, Samba, KDE Connect, Syncthing)

**Teraz łatwo znaleźć i zarządzać wszystkimi pakietami!** 📦✨
