# 🎮 Legion Go NixOS - Konfiguracja z Flakes i Home Manager

Modularna konfiguracja NixOS dla Lenovo Legion Go z użyciem **Nix Flakes** i **Home Manager**.

## 📁 Struktura projektu

```
.
├── flake.nix                    # Flake definition (NixOS + Home Manager)
├── configuration.nix           # Główna konfiguracja NixOS
├── home.nix                    # Główna konfiguracja Home Manager
├── hardware-configuration.nix  # Konfiguracja sprzętowa (opcjonalna)
├── modules/                    # Moduły NixOS
│   ├── default.nix
│   ├── profiles-options.nix
│   ├── system.nix              # Boot, kernel, firmware, bluetooth
│   ├── desktop.nix             # KDE Plasma 6, SDDM, Wayland
│   ├── gaming.nix              # Steam, gamescope, gaming tools
│   ├── handheld.nix            # Tryb handheld (battery limits)
│   ├── docking.nix             # Tryb docking (NTFS, auto-mount)
│   ├── networking.nix          # NetworkManager, optymalizacje
│   └── packages.nix            # Pakiety systemowe
└── home-modules/               # Moduły Home Manager
    └── default.nix
```

## 🚀 Restore systemu (System + Home Manager)

### Wymagania wstępne

- NixOS z włączonymi flakes (domyślnie w NixOS 24.05+)
- Dostęp do internetu
- Uprawnienia sudo

### Krok 1: Sklonuj repozytorium

```bash
# Jeśli masz już zainstalowany git
git clone https://github.com/USER/nixos-legion-go.git
cd nixos-legion-go

# Lub pobierz jako ZIP i rozpakuj
```

### Krok 2: Skopiuj pliki do /etc/nixos

```bash
# Skopiuj całą konfigurację
sudo cp -r . /etc/nixos/

# Upewnij się, że masz hardware-configuration.nix
# Jeśli nie masz, wygeneruj go:
sudo nixos-generate-config
```

### Krok 3: Zbuduj i aktywuj konfigurację

```bash
# Przejdź do katalogu konfiguracji
cd /etc/nixos

# Zbuduj konfigurację (sprawdź czy wszystko działa)
sudo nixos-rebuild build --flake .#legion-go

# Jeśli build się powiódł, aktywuj konfigurację
sudo nixos-rebuild switch --flake .#legion-go

# Lub zbuduj i aktywuj w jednym kroku
sudo nixos-rebuild switch --flake .#legion-go
```

### Krok 4: Zastosuj konfigurację Home Manager

```bash
# Home Manager jest już zintegrowany w flakes
# Po pierwszym rebuild, uruchom:
home-manager switch --flake .#legion-go

# Lub jeśli używasz jako użytkownik:
home-manager switch --flake /etc/nixos#legion-go
```

### Krok 5: Restart (opcjonalnie)

```bash
# Restart zalecany po pierwszej instalacji
sudo reboot
```

## 🔄 Aktualizacja konfiguracji

### Aktualizacja z repozytorium

```bash
cd /etc/nixos
sudo git pull  # Jeśli używasz git
# Lub skopiuj nowe pliki ręcznie

# Zastosuj zmiany
sudo nixos-rebuild switch --flake .#legion-go
home-manager switch --flake .#legion-go
```

### Aktualizacja inputów (nixpkgs, home-manager)

```bash
cd /etc/nixos
sudo nix flake update
sudo nixos-rebuild switch --flake .#legion-go
home-manager switch --flake .#legion-go
```

## 📝 Konfiguracja

### Profile systemowe

W `configuration.nix` możesz przełączać tryby:

```nix
myProfiles.handheld.enable = true;   # Tryb handheld (oszczędzanie energii)
myProfiles.handheld.enable = false;  # Tryb docking (pełna wydajność)
```

### Home Manager

Konfiguracja użytkownika w `home.nix`:
- Pakiety użytkownika
- Konfiguracja programów (git, shell, etc.)
- Pliki konfiguracyjne w `~/.config`

Moduły Home Manager w `home-modules/`:
- Dodawaj własne moduły (np. `git.nix`, `shell.nix`)

## 🛠️ Przydatne komendy

```bash
# Sprawdź konfigurację bez budowania
sudo nixos-rebuild dry-run --flake .#legion-go

# Zobacz co się zmieni
sudo nixos-rebuild list-generations

# Rollback do poprzedniej generacji
sudo nixos-rebuild switch --rollback

# Oczyszczanie starych generacji
sudo nix-collect-garbage -d

# Sprawdź status flakes
nix flake show
```

## 📦 Informacje o systemie

- **System**: NixOS 24.05
- **Desktop**: KDE Plasma 6 (Wayland)
- **Hardware**: Lenovo Legion Go
- **Kernel**: Linux Zen
- **State Version**: 24.05

## 🔧 Rozwiązywanie problemów

### Błąd: "path '/etc/nixos/hardware-configuration.nix' does not exist"

Wygeneruj plik:
```bash
sudo nixos-generate-config
```

### Błąd: "flake 'nixpkgs' was not found"

Upewnij się, że masz włączone flakes:
```bash
# W /etc/nixos/configuration.nix dodaj (jeśli nie ma):
nix.settings.experimental-features = [ "nix-command" "flakes" ];
```

### Home Manager nie działa

Sprawdź czy Home Manager jest poprawnie zintegrowany w `flake.nix` i uruchom:
```bash
home-manager switch --flake .#legion-go
```

## 📚 Dokumentacja

- [NixOS Manual](https://nixos.org/manual/nixos/)
- [Home Manager Manual](https://nix-community.github.io/home-manager/)
- [Nix Flakes](https://nixos.wiki/wiki/Flakes)

## 📄 Licencja

MIT (lub zgodnie z Twoją licencją)
