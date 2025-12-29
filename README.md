# 🎮 Legion Go NixOS - Kompletna dokumentacja
# Modularna konfiguracja NixOS

Konfiguracja jest podzielona na moduły w katalogu `modules/`.

- configuration.nix – punkt wejścia
- default.nix – agregator modułów
- system.nix – boot, firmware, bluetooth
- desktop.nix – KDE, SDDM, Wayland
- packages.nix – pakiety systemowe
- docking.nix / handheld.nix – tryby pracy

/etc/nixos/
├── configuration.nix
├── hardware-configuration.nix
└── modules/
    ├── default.nix
    ├── profiles-options.nix
    ├── system.nix
    ├── desktop.nix
    ├── gaming.nix
    ├── docking.nix
    ├── handheld.nix
    ├── networking.nix
    └── packages.nix

## Restore systemu (5 minut)

```bash
git clone https://github.com/USER/nixos-legion-go
sudo cp -r nixos-legion-go/* /etc/nixos
sudo nixos-rebuild boot
reboot
```

System: NixOS  
Desktop: KDE Plasma 6 (Wayland)  
Hardware: Lenovo Legion Go

