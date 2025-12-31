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

/etc/nixos
├── flake.nix
├── flake.lock
├── hosts/
│   └── legion-go/
│       ├── configuration.nix
│       ├── hardware-configuration.nix
│       └── profiles.nix
├── modules/
│   ├── system.nix
│   ├── networking.nix
│   └── …
├── home/
│   └── draxmen.nix
└── README.md
---

## 🚀 Quick start

```bash
sudo nixos-rebuild switch --flake /etc/nixos#legion-go
```

Pełna instalacja / restore → **INSTALL.md**
