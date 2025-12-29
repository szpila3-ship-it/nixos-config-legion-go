# 🎮 Handheld Daemon - Quick Guide dla Legion Go

## Co to jest Handheld Daemon?

**Handheld Daemon** (hhd) to oficjalne narzędzie które daje Ci pełną kontrolę nad Lenovo Legion Go:

### ✅ Główne funkcje:

- **Natywne wsparcie kontrolerów** Legion Go
  - Działa jak prawdziwy xinput (Xbox controller)
  - Rozpoznawane przez wszystkie gry
  - FPS mode, Mouse mode, Xbox mode
  
- **GUI dla TDP** - graficzny interface zamiast CLI
  - Slider TDP: 5W - 30W
  - Profile: Performance, Balanced, Battery Saver
  - Per-game TDP profiles
  
- **Fan Control** - kontrola wentylatorów
  - Auto curve (zalecane)
  - Custom fan curves
  - Temperatura CPU/GPU w czasie rzeczywistym
  
- **Quick Access Menu** - naciśnij przycisk Legion
  - TDP control
  - Fan profiles
  - Display settings
  - Controller config
  
- **Gyroscope support** - kontrola ruchowa
  - Steam Input integration
  - Per-game sensitivity

---

## 🚀 Jak używać Handheld Daemon?

### 1. Sprawdź czy działa:

```bash
# Status usługi
systemctl --user status hhd@draxmen

# Powinno być: active (running)
```

Jeśli nie działa:
```bash
# Start
systemctl --user start hhd@draxmen

# Autostart
systemctl --user enable hhd@draxmen
```

---

### 2. Otwórz GUI:

**Metoda 1: Przycisk Legion**
- Naciśnij **przycisk Legion** (lewy kontroler, pod padem)
- Otworzy się Quick Access Menu
- Dostępne: TDP, Fan, Display, Controller settings

**Metoda 2: Przeglądarka**
```bash
# Otwórz w przeglądarce
firefox http://localhost:5335

# Lub
chromium http://localhost:5335
```

**Metoda 3: Desktop shortcut**
- Stwórz skrót na pulpicie do `http://localhost:5335`

---

### 3. Kontrola TDP:

#### Z GUI:
1. Otwórz http://localhost:5335
2. Zakładka **Power**
3. **Slider TDP**: 5W - 30W
4. Presets:
   - **Max Performance**: 30W (zasilacz, demanding games)
   - **Balanced**: 20W (ogólne użycie)
   - **Battery Saver**: 12W (browsing, indie games)
   - **Extreme Battery**: 8W (ebook reading, video)

#### Z CLI (backup jeśli GUI nie działa):
```bash
# Ustaw TDP przez hhd CLI
hhd set tdp 20

# Lub przez ryzenadj (jeśli hhd nie działa)
sudo ryzenadj --stapm-limit=20000 --fast-limit=20000 --slow-limit=20000
```

---

### 4. Fan Control:

#### Auto (zalecane):
```
GUI -> Fan -> Mode: Auto
```
- Automatyczna krzywa w zależności od temperatury
- Cichy podczas brania
- Głośny podczas gaming

#### Custom Curve:
```
GUI -> Fan -> Mode: Custom
```
Ustaw punkty:
- 40°C = 20% (cichy)
- 60°C = 40% (normalny)
- 75°C = 70% (gaming)
- 85°C = 100% (max load)

---

### 5. Controller Modes:

Handheld Daemon wspiera różne tryby kontrolerów:

#### **Xbox Mode** (domyślny)
- Kontrolery działają jak Xbox gamepad
- Najlepsza kompatybilność z grami
- Steam Input OFF

#### **FPS Mode**
- Prawy stick = mysz
- Lewy stick = WASD
- Idealne dla FPS bez gamepad support

#### **Mouse Mode**
- Oba kontrolery sterują myszą
- Przydatne dla desktop navigation

Zmiana trybu:
```
GUI -> Controller -> Mode -> wybierz Xbox/FPS/Mouse
```

---

## 🔧 Konfiguracja zaawansowana

### Plik config:
```bash
# Lokalizacja (automatycznie tworzony)
~/.config/hhd/hhd.yml

# Edycja (opcjonalnie)
nano ~/.config/hhd/hhd.yml
```

### Per-game TDP profiles:

1. Otwórz GUI
2. Zakładka **Games**
3. Dodaj grę (wykrywa automatycznie z Steam)
4. Ustaw TDP dla tej gry
5. Auto-switch gdy uruchamiasz grę

Przykład:
```
Cyberpunk 2077: 30W (max performance)
Hades: 15W (balanced)
Stardew Valley: 10W (battery saver)
```

---

## 📊 Monitoring i statystyki

### W GUI:
- **Dashboard** - overview:
  - Current TDP
  - CPU/GPU temperature
  - Fan RPM
  - Battery %
  - Power draw (W)

### CLI monitoring:
```bash
# Logi na żywo
journalctl --user -u hhd@draxmen -f

# Ostatnie 50 linii
journalctl --user -u hhd@draxmen --no-pager | tail -50

# Temperatura
sensors

# Fan RPM
cat /sys/class/hwmon/hwmon*/fan1_input
```

---

## ❓ Troubleshooting

### Daemon nie działa:

```bash
# Restart usługi
systemctl --user restart hhd@draxmen

# Sprawdź logi
journalctl --user -u hhd@draxmen --no-pager | tail -100

# Sprawdź błędy
systemctl --user status hhd@draxmen
```

Jeśli pokazuje błąd o portach:
```bash
# Sprawdź czy port 5335 jest zajęty
ss -tlnp | grep 5335

# Zabij proces jeśli jest
sudo fuser -k 5335/tcp

# Restart hhd
systemctl --user restart hhd@draxmen
```

---

### Kontrolery nie działają:

```bash
# 1. Sprawdź urządzenia hidraw
ls -la /dev/hidraw*

# Powinno być: crw-rw----+ (tag uaccess)
# Jeśli nie:

# 2. Sprawdź udev rules
cat /etc/udev/rules.d/*legion*.rules

# 3. Reload udev
sudo udevadm control --reload-rules
sudo udevadm trigger

# 4. Restart hhd
systemctl --user restart hhd@draxmen

# 5. Sprawdź logi
journalctl --user -u hhd@draxmen -f
```

Jeśli nadal nie działa:
```bash
# Sprawdź czy kontrolery są wykryte
lsusb | grep -i lenovo

# Powinno pokazać:
# Bus XXX Device XXX: ID 17ef:XXXX Lenovo ...

# Jeśli nie - reboot może pomóc
sudo reboot
```

---

### GUI nie otwiera się:

```bash
# 1. Sprawdź czy daemon działa
systemctl --user status hhd@draxmen

# 2. Sprawdź port 5335
ss -tlnp | grep 5335

# Powinno pokazać:
# LISTEN ... 127.0.0.1:5335

# 3. Test connection
curl http://localhost:5335

# Powinno zwrócić HTML

# 4. Sprawdź firewall (jeśli włączony)
sudo firewall-cmd --list-ports

# 5. Otwórz w innej przeglądarce
chromium http://localhost:5335
```

---

### TDP nie zmienia się:

```bash
# 1. Sprawdź czy zmiany są zapisywane
cat ~/.config/hhd/hhd.yml | grep tdp

# 2. Sprawdź czy ryzenadj działa
sudo ryzenadj --info

# 3. Sprawdź uprawnienia MSR
ls -la /dev/cpu/*/msr

# 4. Jeśli brak - załaduj moduł
sudo modprobe msr

# 5. Check kernel modules
lsmod | grep msr
```

---

### Fan control nie działa:

```bash
# 1. Sprawdź czy fan jest wykryty
sensors | grep -i fan

# 2. Sprawdź hwmon
ls -la /sys/class/hwmon/

# 3. Znajdź fan control
cat /sys/class/hwmon/hwmon*/name
cat /sys/class/hwmon/hwmon*/fan*_input

# 4. Manual fan test (tylko dla testów!)
# NIE rób tego często - może uszkodzić system
echo 200 | sudo tee /sys/class/hwmon/hwmon*/pwm1

# 5. Sprawdź logi hhd
journalctl --user -u hhd@draxmen | grep -i fan
```

---

## 📊 Handheld Daemon vs RyzenAdj

| Feature | RyzenAdj (CLI) | Handheld Daemon (GUI) |
|---------|----------------|----------------------|
| **TDP Control** | ✅ CLI only | ✅ GUI + CLI |
| **Fan Control** | ❌ | ✅ Full control |
| **Controller Support** | ❌ | ✅ Native xinput |
| **Quick Menu** | ❌ | ✅ Legion button |
| **Per-game profiles** | ❌ | ✅ Auto-switch |
| **Gyro support** | ❌ | ✅ Steam Input |
| **GUI Interface** | ❌ | ✅ Web-based |
| **Battery optimization** | ❌ Manual | ✅ Auto profiles |
| **Updates** | ❌ Manual | ✅ Przez NixOS |

### Verdict: **Handheld Daemon >> RyzenAdj** 🏆

---

## 🎯 Rekomendowane ustawienia

### Gaming na zasilaczu:
```
TDP: 25-30W
Fan: Auto (lub Custom aggressive)
Controller: Xbox mode
Gyro: Enabled (dla supportowanych gier)
```

### Gaming na baterii:
```
TDP: 12-15W
Fan: Auto
Controller: Xbox mode
Display: 60Hz (zamiast 144Hz)
```

### Browsing / Praca:
```
TDP: 8-12W
Fan: Quiet (lub Auto)
Controller: Mouse mode (dla desktop nav)
Display: 60Hz
```

### Extreme battery (wideo, czytanie):
```
TDP: 5-8W
Fan: Silent
Controller: Off
Display: 60Hz
Brightness: 30-50%
```

---

## 💡 Pro Tips

### 1. **Auto-profile switching**
Stwórz profile dla różnych scenariuszy:
- `Gaming-AC` (30W, auto fan)
- `Gaming-Battery` (15W, quiet fan)
- `Desktop` (10W, silent)
- `Video` (8W, silent)

### 2. **Gyro w Steam**
Włącz w Steam Input dla lepszej celności w FPS:
```
Steam -> Controller Settings -> Gyro -> Enable
hhd GUI -> Controller -> Gyro -> Sensitivity: Medium
```

### 3. **Quick TDP switch**
Stwórz desktop shortcuts:
```bash
# 30W
hhd set tdp 30

# 15W
hhd set tdp 15

# 8W
hhd set tdp 8
```

### 4. **Per-game optimization**
Nie używaj jednego TDP dla wszystkiego:
- AAA games: 25-30W
- Indie games: 12-15W
- Retro/emulacja: 8-12W
- 2D games: 8-10W

### 5. **Monitor battery life**
```bash
# Battery status
acpi -b

# Power consumption
cat /sys/class/power_supply/BAT*/power_now
```

---

## 🔗 Dodatkowe zasoby

### Oficjalne:
- **GitHub**: https://github.com/hhd-dev/hhd
- **Docs**: https://hhd.dev/
- **Discord**: https://discord.gg/hhd-dev

### NixOS specific:
- **NixOS Wiki**: https://nixos.wiki/
- **Legion Go on Linux**: https://www.reddit.com/r/LegionGo/

### Community:
- **r/LegionGo**: Reddit community
- **r/SteamDeck**: Wiele tipów działa też dla Legion Go

---

## 🆚 Alternatywy (jeśli hhd nie działa)

### 1. CoreCtrl
GUI dla kontroli AMD GPU/CPU (bez kontrolerów)
```nix
# W packages.nix
corectrl
```

### 2. RyzenAdj (pure CLI)
```bash
# Manual TDP
sudo ryzenadj --stapm-limit=20000 --fast-limit=20000 --slow-limit=20000
```

### 3. MangoHud (monitoring only)
```bash
# Overlay w grze
mangohud %command%
```

---

## 🎉 Podsumowanie

**Handheld Daemon jest absolutnie najlepszym rozwiązaniem dla Legion Go na Linux!**

✅ Wszystko w jednym GUI  
✅ Natywne kontrolery  
✅ Per-game profiles  
✅ Fan control  
✅ Gyro support  
✅ Auto-switching  
✅ Battery optimization  

**Setup raz, ciesz się zawsze!** 🚀

---

## 📝 Quick reference commands

```bash
# Status
systemctl --user status hhd@draxmen

# Start
systemctl --user start hhd@draxmen

# Stop
systemctl --user stop hhd@draxmen

# Restart
systemctl --user restart hhd@draxmen

# Logi
journalctl --user -u hhd@draxmen -f

# GUI
firefox http://localhost:5335

# Config
nano ~/.config/hhd/hhd.yml

# TDP CLI
hhd set tdp 20

# Fan test
sensors | grep -i fan
```

**Enjoy your fully optimized Legion Go! 🎮✨**
