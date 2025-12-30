{ config, pkgs, ... }:

{
  # === NETWORKING ===
  networking.hostName = "legion-go";
  networking.networkmanager.enable = true;
  networking.firewall.enable = false;

  # === OPTYMALIZACJE SIECIOWE ===
  boot.kernel.sysctl = {
    # TCP
    "net.ipv4.tcp_fastopen" = 3;
    "net.ipv4.tcp_congestion_control" = "bbr";
    "net.core.default_qdisc" = "fq";
    
    # Bufory
    "net.core.rmem_max" = 16777216;
    "net.core.wmem_max" = 16777216;
    "net.ipv4.tcp_rmem" = "4096 87380 16777216";
    "net.ipv4.tcp_wmem" = "4096 65536 16777216";
  };
}
