# 📦 Instrukcja przeniesienia konfiguracji na komputer

## Metoda 1: Git (zalecana)

### Na komputerze źródłowym (gdzie masz konfigurację):

```bash
# Jeśli jeszcze nie masz repozytorium git:
cd /home/draxmen/CursorRepo/nixos-config-legion-go
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/TWOJ_USER/nixos-legion-go.git
git push -u origin main

# Lub jeśli już masz repo:
git add .
git commit -m "Update config"
git push
```

### Na docelowym komputerze:

```bash
# Sklonuj repozytorium
cd /tmp
git clone https://github.com/TWOJ_USER/nixos-legion-go.git

# Skopiuj do /etc/nixos
sudo cp -r nixos-legion-go/* /etc/nixos/
cd /etc/nixos

# Wygeneruj hardware-configuration.nix (jeśli nie ma)
sudo nixos-generate-config

# Zastosuj konfigurację
sudo nixos-rebuild switch --flake .#legion-go
home-manager switch --flake .#legion-go
```

---

## Metoda 2: Kopiowanie przez USB/SSH

### Opcja A: USB Pendrive

```bash
# Na komputerze źródłowym - skopiuj na USB
cp -r /home/draxmen/CursorRepo/nixos-config-legion-go /media/USB/

# Na docelowym komputerze - skopiuj z USB
sudo cp -r /media/USB/nixos-config-legion-go/* /etc/nixos/
cd /etc/nixos

# Wygeneruj hardware-configuration.nix
sudo nixos-generate-config

# Zastosuj konfigurację
sudo nixos-rebuild switch --flake .#legion-go
home-manager switch --flake .#legion-go
```

### Opcja B: SCP (przez SSH)

```bash
# Na komputerze źródłowym - wyślij przez SSH
scp -r /home/draxmen/CursorRepo/nixos-config-legion-go user@docelowy-komputer:/tmp/

# Na docelowym komputerze (przez SSH lub lokalnie)
sudo cp -r /tmp/nixos-config-legion-go/* /etc/nixos/
cd /etc/nixos

# Wygeneruj hardware-configuration.nix
sudo nixos-generate-config

# Zastosuj konfigurację
sudo nixos-rebuild switch --flake .#legion-go
home-manager switch --flake .#legion-go
```

---

## Metoda 3: Rsync (synchronizacja)

```bash
# Na komputerze źródłowym - synchronizuj przez SSH
rsync -avz --exclude '.git' \
  /home/draxmen/CursorRepo/nixos-config-legion-go/ \
  user@docelowy-komputer:/tmp/nixos-config/

# Na docelowym komputerze
sudo cp -r /tmp/nixos-config/* /etc/nixos/
cd /etc/nixos
sudo nixos-generate-config
sudo nixos-rebuild switch --flake .#legion-go
home-manager switch --flake .#legion-go
```

---

## Metoda 4: Archiwum (tar/zip)

### Na komputerze źródłowym:

```bash
cd /home/draxmen/CursorRepo
tar -czf nixos-config.tar.gz nixos-config-legion-go/
# Lub
zip -r nixos-config.zip nixos-config-legion-go/
```

### Przenieś archiwum (USB/SSH/email) i na docelowym:

```bash
# Rozpakuj
cd /tmp
tar -xzf nixos-config.tar.gz
# Lub
unzip nixos-config.zip

# Skopiuj
sudo cp -r nixos-config-legion-go/* /etc/nixos/
cd /etc/nixos

# Wygeneruj hardware-configuration.nix
sudo nixos-generate-config

# Zastosuj
sudo nixos-rebuild switch --flake .#legion-go
home-manager switch --flake .#legion-go
```

---

## ⚠️ Ważne uwagi

1. **hardware-configuration.nix** - Ten plik jest specyficzny dla każdego komputera. Zawsze wygeneruj go na docelowym:
   ```bash
   sudo nixos-generate-config
   ```

2. **Sprawdź przed zastosowaniem**:
   ```bash
   # Test build (nie aplikuje zmian)
   sudo nixos-rebuild build --flake .#legion-go
   ```

3. **Backup przed zmianami**:
   ```bash
   # Zrób backup obecnej konfiguracji
   sudo cp -r /etc/nixos /etc/nixos.backup
   ```

4. **Jeśli coś pójdzie nie tak**:
   ```bash
   # Rollback do poprzedniej generacji
   sudo nixos-rebuild switch --rollback
   ```

---

## 🔄 Aktualizacja w przyszłości

Jeśli używasz Git, po prostu:
```bash
cd /etc/nixos
sudo git pull
sudo nixos-rebuild switch --flake .#legion-go
home-manager switch --flake .#legion-go
```

