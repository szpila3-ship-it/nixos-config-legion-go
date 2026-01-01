{ ... }:
{
  programs.bash = {
    enable = true;

    shellAliases = {
      ll = "ls -lah --color=auto";
      gs = "git status";
      ga = "git add";
      gc = "git commit";
      rebuild = "sudo nixos-rebuild switch --flake /etc/nixos#legion-go";
      hm = "systemctl status home-manager-draxmen.service";
      ff = "fastfetch";
    };
  };
}
