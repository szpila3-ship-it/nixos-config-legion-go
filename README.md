# NixOS – Lenovo Legion Go 🎮

> Status: **stable**
> Last verified: 2024-12-30
> Device: Lenovo Legion Go


Modularna konfiguracja **NixOS + Home Manager**
z automatycznym profilem **handheld / docked**.

---

## ✨ Features
- 🔋 Handheld mode (oszczędzanie energii, touch UX)
- 🖥 Docked mode (zewnętrzny monitor, dyski, desktop apps)
- 🔄 Automatyczna detekcja docka (DP / HDMI – DRM)
- 🧩 Modularna struktura (`modules/`)
- 🏠 Home Manager per-user (`draxmen`)

---

## 🔄 Auto dock / handheld

Profil systemu wykrywany automatycznie:

- **handheld** – brak zewnętrznego monitora
- **docked** – wykryty DP / HDMI

Aktualny stan:
```bash
cat /run/nixos-profile-mode
```

---

## 🗂 Struktura repo

/etc/nixos/
├── flake.nix
├── flake.lock
├── configuration.nix
├── hardware-configuration.nix
├── modules/
│   ├── default.nix
│   ├── system.nix
│   ├── packages.nix
│   ├── desktop.nix
│   ├── networking.nix
│   ├── gaming.nix
│   ├── handheld.nix
│   ├── docking.nix
│   └── profiles-options.nix
├── home.nix
├── home-modules/
│   └── default.nix
├── README.md
└── INSTALL.md

---

## 🚀 Quick start

```bash
sudo nixos-rebuild switch --flake /etc/nixos#legion-go
```

Pełna instalacja / restore → **INSTALL.md**
