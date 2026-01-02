{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    kitty
    # alacritty
    konsole
  ];
  
  # Terminal domyślnie
  environment.sessionVariables = {
    TERMINAL = "konsole";
  };
}
