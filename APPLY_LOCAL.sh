#!/usr/bin/env bash
# Skrypt do zastosowania konfiguracji na lokalnym komputerze

set -e

echo "🚀 Zastosowywanie konfiguracji NixOS z flakes..."

# Sprawdź czy jesteś w odpowiednim katalogu
if [ ! -f "flake.nix" ]; then
    echo "❌ Błąd: Uruchom skrypt z katalogu nixos-config-legion-go"
    exit 1
fi

# Krok 1: Skopiuj konfigurację do /etc/nixos
echo "📦 Kopiowanie konfiguracji do /etc/nixos..."
sudo cp -r . /etc/nixos/

# Krok 2: Przejdź do /etc/nixos
cd /etc/nixos

# Krok 3: Sprawdź czy hardware-configuration.nix istnieje
if [ ! -f "hardware-configuration.nix" ]; then
    echo "⚠️  hardware-configuration.nix nie istnieje, generowanie..."
    sudo nixos-generate-config
fi

# Krok 4: Zbuduj konfigurację (test)
echo "🔨 Budowanie konfiguracji (test)..."
sudo nixos-rebuild build --flake .#legion-go

# Krok 5: Zastosuj konfigurację
echo "✨ Zastosowywanie konfiguracji..."
sudo nixos-rebuild switch --flake .#legion-go

# Krok 6: Zastosuj Home Manager
echo "🏠 Zastosowywanie Home Manager..."
home-manager switch --flake .#legion-go

echo "✅ Gotowe! Konfiguracja została zastosowana."
echo "💡 Możesz teraz zrestartować system: sudo reboot"

