{ config, pkgs, ... }:

{
  # ═══════════════════════════════════════════════════════════════════════════
  # NETWORKING.NIX - Konfiguracja sieci
  # ═══════════════════════════════════════════════════════════════════════════
  # Nazwa hosta, NetworkManager i optymalizacje TCP dla lepszej wydajności
  # sieci (gaming, streaming, downloads).
  # ═══════════════════════════════════════════════════════════════════════════

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ PODSTAWOWA KONFIGURACJA                                             │
  # └─────────────────────────────────────────────────────────────────────┘
  
  networking.hostName = "legion-go";
  networking.networkmanager.enable = true;

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ OPTYMALIZACJE TCP/IP                                                │
  # └─────────────────────────────────────────────────────────────────────┘
  # Ustawienia kernel dla lepszej wydajności sieci
  
  boot.kernel.sysctl = {
    # ── TCP Fast Open ──
    # Przyspiesza nawiązywanie połączeń TCP
    # 3 = klient + serwer
    "net.ipv4.tcp_fastopen" = 3;
    
    # ── BBR Congestion Control ──
    # Nowoczesny algorytm kontroli przeciążenia od Google
    # Lepsze wykorzystanie pasma, niższe latencje
    "net.ipv4.tcp_congestion_control" = "bbr";
    "net.core.default_qdisc" = "fq";           # Fair Queue (wymagane dla BBR)
    
    # ── Bufory sieciowe ──
    # Większe bufory = lepsze wykorzystanie szybkich połączeń
    "net.core.rmem_max" = 16777216;            # 16MB receive buffer max
    "net.core.wmem_max" = 16777216;            # 16MB send buffer max
    
    # Auto-tuning buforów TCP (min, default, max)
    "net.ipv4.tcp_rmem" = "4096 87380 16777216";   # 4KB - 85KB - 16MB
    "net.ipv4.tcp_wmem" = "4096 65536 16777216";   # 4KB - 64KB - 16MB
  };

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ AVAHI - mDNS / Zeroconf                                             │
  # └─────────────────────────────────────────────────────────────────────┘
  # Wykrywanie urządzeń w sieci lokalnej (Chromecast, drukarki, etc)
  
  services.avahi = {
    enable = true;
    nssmdns4 = true;              # Rozwiązywanie nazw .local
    openFirewall = true;          # Automatycznie otwórz porty mDNS
  };

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ SAMBA - Windows File Sharing                                        │
  # └─────────────────────────────────────────────────────────────────────┘
  # Udostępnianie plików dla urządzeń Windows w sieci lokalnej
  
  services.samba = {
    enable = true;
    openFirewall = true;
    
    settings = {
      global = {
        "workgroup" = "WORKGROUP";
        "server string" = "Legion Go";
        "netbios name" = "legion-go";
        "security" = "user";
        "hosts allow" = "192.168. 127.";
        "guest account" = "nobody";
        "map to guest" = "bad user";
      };
      
      "draxmen-home" = {
        path = "/home/draxmen";
        browseable = "yes";
        "read only" = "no";
        "guest ok" = "no";
        "valid users" = "draxmen";
        "create mask" = "0644";
        "directory mask" = "0755";
      };
    };
  };

  # Użytkownik Samba (hasło ustawisz przez: sudo smbpasswd -a draxmen)
  services.samba-wsdd = {
    enable = true;              # WS-Discovery dla Windows 10/11
    openFirewall = true;
  };
}
