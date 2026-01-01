#!/usr/bin/env bash
set -euo pipefail

echo "🔄 Updating flake inputs..."
cd /etc/nixos
nix flake update

echo "🧪 Building system (test only, no switch)..."
sudo nixos-rebuild build --flake /etc/nixos#legion-go

echo "✅ Build OK. Switching configuration..."
sudo nixos-rebuild switch --flake /etc/nixos#legion-go

echo "💾 Committing flake.lock..."
git add flake.lock
git commit -m "flake: update inputs" || true

echo "🎉 Update applied successfully."
