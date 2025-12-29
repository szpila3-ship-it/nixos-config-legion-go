#!/usr/bin/env bash

# ═══════════════════════════════════════════════════════════════════════════
# setup-nixos-git-backup.sh
# ═══════════════════════════════════════════════════════════════════════════
# Skrypt do konfiguracji Git backup dla /etc/nixos
# Uruchom jako root: sudo bash setup-nixos-git-backup.sh
# ═══════════════════════════════════════════════════════════════════════════

set -e

NIXOS_DIR="/etc/nixos"
BACKUP_BRANCH="main"

echo "═══════════════════════════════════════════════════════════════════════════"
echo "  NixOS Configuration Git Backup Setup"
echo "═══════════════════════════════════════════════════════════════════════════"
echo ""

# Sprawdź czy jesteś root
if [[ $EUID -ne 0 ]]; then
   echo "❌ Ten skrypt musi być uruchomiony jako root (sudo)"
   exit 1
fi

cd "$NIXOS_DIR"

# ┌─────────────────────────────────────────────────────────────────────┐
# │ KROK 1: Inicjalizacja Git                                          │
# └─────────────────────────────────────────────────────────────────────┘

if [ -d ".git" ]; then
    echo "✅ Git repository już istnieje w $NIXOS_DIR"
else
    echo "📦 Inicjalizacja Git repository..."
    git init
    git branch -M "$BACKUP_BRANCH"
    echo "✅ Git zainicjalizowany"
fi

# ┌─────────────────────────────────────────────────────────────────────┐
# │ KROK 2: .gitignore                                                 │
# └─────────────────────────────────────────────────────────────────────┘

if [ ! -f ".gitignore" ]; then
    echo "📝 Tworzenie .gitignore..."
    cat > .gitignore << 'EOF'
# Hardware configuration (specyficzny dla maszyny)
hardware-configuration.nix

# Build artifacts
result
result-*

# Backup files
*.backup
*.bak
*~

# Sensitive data
secrets.nix
secrets/
*.key
*.pem
EOF
    echo "✅ .gitignore utworzony"
else
    echo "✅ .gitignore już istnieje"
fi

# ┌─────────────────────────────────────────────────────────────────────┐
# │ KROK 3: Git config                                                 │
# └─────────────────────────────────────────────────────────────────────┘

echo ""
echo "📋 Konfiguracja Git..."
read -p "Twój email Git (np. your@email.com): " git_email
read -p "Twoje imię Git (np. Twoje Imię): " git_name

git config user.email "$git_email"
git config user.name "$git_name"

echo "✅ Git skonfigurowany"

# ┌─────────────────────────────────────────────────────────────────────┐
# │ KROK 4: Initial commit                                             │
# └─────────────────────────────────────────────────────────────────────┘

echo ""
echo "📦 Tworzenie initial commit..."
git add .
git commit -m "Initial NixOS configuration commit" || echo "⚠️  Brak zmian do commitowania"

echo ""
echo "✅ Setup zakończony!"
echo ""
echo "═══════════════════════════════════════════════════════════════════════════"
echo "  NASTĘPNE KROKI:"
echo "═══════════════════════════════════════════════════════════════════════════"
echo ""
echo "1. 📁 LOKALNY BACKUP:"
echo "   Po każdej zmianie konfiguracji:"
echo "   $ sudo nixos-rebuild switch"
echo "   $ cd /etc/nixos"
echo "   $ sudo git add -A"
echo "   $ sudo git commit -m 'Opis zmian'"
echo ""
echo "2. 🌐 REMOTE BACKUP (GitHub/GitLab - OPCJONALNE):"
echo ""
echo "   a) Stwórz prywatne repo na GitHub/GitLab (np. nixos-config)"
echo ""
echo "   b) Dodaj remote:"
echo "      $ cd /etc/nixos"
echo "      $ sudo git remote add origin https://github.com/TWOJ_USERNAME/nixos-config.git"
echo ""
echo "   c) Push:"
echo "      $ sudo git push -u origin $BACKUP_BRANCH"
echo ""
echo "3. 🔄 ALIAS dla łatwego commitowania:"
echo "   Dodaj do ~/.bashrc lub ~/.zshrc:"
echo "   alias nixos-commit='cd /etc/nixos && sudo git add -A && sudo git commit'"
echo ""
echo "   Użycie:"
echo "   $ nixos-commit -m \"Dodano KDE Connect\""
echo ""
echo "4. 📜 HISTORIA ZMIAN:"
echo "   $ cd /etc/nixos"
echo "   $ sudo git log --oneline"
echo ""
echo "5. ⏮️  ROLLBACK do poprzedniej wersji (jeśli coś pójdzie nie tak):"
echo "   $ cd /etc/nixos"
echo "   $ sudo git log          # Zobacz historię"
echo "   $ sudo git checkout <commit-hash> ."
echo "   $ sudo nixos-rebuild switch"
echo ""
echo "═══════════════════════════════════════════════════════════════════════════"
