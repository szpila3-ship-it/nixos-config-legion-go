{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    kitty
    # alacritty
  ] ++ (with pkgs.kdePackages; [
    konsole
  ]);
  
  environment.sessionVariables = {
    TERMINAL = "kitty";
  };
}
