{ config, pkgs, ... }:

let
  LOGO = "nixos";
in
{
  programs.fastfetch.enable = true;

  xdg.configFile."fastfetch/config.jsonc".text =
    builtins.replaceStrings
      ["@LOGO@"]
      [LOGO]
      (builtins.readFile ../configs/fastfetch.jsonc.in);

   programs.bash = {
     enable = true;
     bashrcExtra = ''
       fastfetch
     '';
    };
}
