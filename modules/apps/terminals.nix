{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    kitty
    # alacritty
  ];
  
  # Kitty domyślnie
  environment.sessionVariables = {
    TERMINAL = "kitty";
  };
}
