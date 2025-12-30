{ ... }:
{
  imports = [
    # options / profiles
    ./profiles-options.nix

    # core system
    ./system.nix
    ./networking.nix
    ./packages.nix

    # desktop & features
    ./desktop.nix
    ./gaming.nix
    ./handheld.nix
    ./docking.nix
  ];
}
