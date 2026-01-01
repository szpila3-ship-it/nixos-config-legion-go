{ ... }:
{
  imports = [
    # options / profiles
    ./profiles-options.nix

    # core system
    ./boot.nix
    ./system.nix
    ./networking.nix

    # desktop & features
    ./desktop.nix
    ./gaming.nix
    ./handheld.nix
    ./docking.nix
  ];
}
