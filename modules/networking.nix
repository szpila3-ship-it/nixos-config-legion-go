{ config, pkgs, ... }:

{
  # === NETWORKING ===
  networking.hostName = "legion-go";
  networking.networkmanager.enable = true;

  # === TAILSCALE (VPN) ===
  services.tailscale.enable = true;

  # === FIREWALL ===
  networking.firewall = {
    enable = true;

    # Porty TCP
    allowedTCPPorts = [
      # SMB/CIFS (dla Unraid - tylko jeśli NIE używasz Tailscale)
      # 139   # SMB
      # 445   # SMB over TCP

      # Inne porty (odkomentuj jeśli potrzebne)
      # 22    # SSH
      # 80    # HTTP
      # 443   # HTTPS
      # 3000  # Dev servers
      # 8080  # Alternative HTTP
    ];

    # Porty UDP
    allowedUDPPorts = [
      51820   # WireGuard (domyślny port)
      41641   # Tailscale (domyślny port)

      # SMB/NetBIOS (tylko jeśli NIE używasz Tailscale)
      # 137   # NetBIOS Name Service
      # 138   # NetBIOS Datagram Service
    ];

    # Zaufane interfejsy - ZALECANE dla VPN
    # Cały ruch przez te interfejsy jest dozwolony
    trustedInterfaces = [
      "lo"          # localhost (zawsze)
      "tailscale0"  # Tailscale VPN
      # "wg0"       # WireGuard (odkomentuj jeśli używasz)
    ];

    # Debugging (ustaw true jeśli masz problemy z połączeniem)
    logRefusedConnections = false;

    # Pingowanie (ICMP)
    allowPing = true;
  };

  # === OPTYMALIZACJE SIECIOWE ===
  boot.kernel.sysctl = {
    # TCP Performance
    "net.ipv4.tcp_fastopen" = 3;
    "net.ipv4.tcp_congestion_control" = "bbr";
    "net.core.default_qdisc" = "fq";

    # Zwiększone bufory dla lepszej przepustowości
    "net.core.rmem_max" = 16777216;
    "net.core.wmem_max" = 16777216;
    "net.ipv4.tcp_rmem" = "4096 87380 16777216";
    "net.ipv4.tcp_wmem" = "4096 65536 16777216";

    # IPv4 Forwarding (jeśli chcesz routować ruch przez VPN)
    # "net.ipv4.ip_forward" = 1;
  };
}
