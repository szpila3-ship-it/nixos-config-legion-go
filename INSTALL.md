# Installation / Restore

---

## Recommended method (Git)

```bash
sudo git clone git@github.com:szpila3-ship-it/nixos-config-legion-go.git /etc/nixos
sudo nixos-rebuild switch --flake /etc/nixos#legion-go
```

---

## Quick restore (5 minutes)

```bash
cd /etc/nixos
sudo nixos-rebuild switch --flake .#legion-go
```

---

## Hardware configuration

```bash
sudo nixos-generate-config
```

---

## Home Manager

Home Manager jest zintegrowany z flake:

```bash
sudo nixos-rebuild switch --flake .#legion-go
```
