{ ... }:
{
  programs.bash = {
    enable = true;

    shellAliases = {
      # NixOS
  rb = "sudo nixos-rebuild switch --flake /etc/nixos#legion-go";
  rbt = "sudo nixos-rebuild test --flake /etc/nixos#legion-go";
  rbb = "sudo nixos-rebuild boot --flake /etc/nixos#legion-go";
  rbtrace = "sudo nixos-rebuild switch --flake /etc/nixos#legion-go --show-trace";

  # Nix
  ns = "nix search nixpkgs";
  nb = "nix build";
  nr = "nix run";
  ne = "nix eval";

  # Git (globalne)
  gs = "git status";
  gl = "git log --oneline --graph --decorate";

  # Fastfetch / utils
      ff = "fastfetch";
      ll = "ls -lah --color=auto";

      # Git (user)
      ga = "git add";
      gc = "git commit";
      gca = "git commit -a";
      gp = "git push";
    };
  };
}
