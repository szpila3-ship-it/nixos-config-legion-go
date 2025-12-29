{ config, pkgs, ... }:

{
  # ═══════════════════════════════════════════════════════════════════════════
  # GAMING.NIX - Konfiguracja dla gier
  # ═══════════════════════════════════════════════════════════════════════════
  # Optymalizacja systemu pod gaming: Steam, GameScope, wsparcie AMD GPU,
  # zarządzanie energią i konfiguracja firewall dla multiplayer.
  # ═══════════════════════════════════════════════════════════════════════════

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ GRAFIKA - AMD GPU                                                   │
  # └─────────────────────────────────────────────────────────────────────┘
  # Wsparcie OpenGL/Vulkan dla AMD (Legion Go: AMD Radeon 780M)
  
  hardware.opengl = {
    enable = true;
    driSupport32Bit = true;         # Wymagane dla gier 32-bit (Steam, Wine)
  };

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ GAMEMODE - Optymalizacja podczas gry                               │
  # └─────────────────────────────────────────────────────────────────────┘
  # Automatyczne przełączanie governor CPU, priorytetów i innych
  # Aktywuje się przez: gamemoderun <game>
  
  programs.gamemode.enable = true;

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ STEAM                                                               │
  # └─────────────────────────────────────────────────────────────────────┘
  
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;    # Porty dla Steam Remote Play
    gamescopeSession.enable = true;    # Sesja GameScope dla Big Picture
  };

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ GAMESCOPE                                                           │
  # └─────────────────────────────────────────────────────────────────────┘
  # Mikrokompozytor dla gier z FSR upscaling i kontrolą refresh rate
  
  programs.gamescope = {
    enable = true;
    capSysNice = true;                  # Pozwala na RT priority (niższe latencje)
  };
  
  # Fix dla sandboxingu (Bottles, niektóre gry)
  # Bez tego bubblewrap nie działa
  security.unprivilegedUsernsClone = true;

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ ZARZĄDZANIE ENERGIĄ                                                 │
  # └─────────────────────────────────────────────────────────────────────┘
  # TLP dla oszczędzania baterii z agresywnymi profilami gaming
  
  services.power-profiles-daemon.enable = false;  # Konfliktuje z TLP
  
  services.tlp = {
    enable = true;
    settings = {
      # Na zasilaczu: maksymalna wydajność
      CPU_SCALING_GOVERNOR_ON_AC = "performance";
      CPU_BOOST_ON_AC = 1;
      
      # Na baterii: oszczędzanie
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
      CPU_BOOST_ON_BAT = 0;
    };
  };

  # ┌─────────────────────────────────────────────────────────────────────┐
  # │ FIREWALL - Steam Remote Play                                       │
  # └─────────────────────────────────────────────────────────────────────┘
  # Porty wymagane dla streamowania gier przez Steam
  
  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ 
      3216        # Steam In-Home Streaming
      27036       # Steam Client
      27037       # Steam Remote Play
    ];
    allowedUDPPorts = [ 
      3216        # Steam In-Home Streaming
      27031       # Steam Discovery
      27036       # Steam Remote Play
    ];
  };
}
