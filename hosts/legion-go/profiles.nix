{
  imports = [
    ../../modules/boot.nix
    ../../modules/system.nix
    ../../modules/networking.nix
    ../../modules/desktop.nix
    ../../modules/docking.nix
    ../../modules/gaming.nix
    ../../modules/handheld.nix
  ];

  handheld.enable = true;
}
