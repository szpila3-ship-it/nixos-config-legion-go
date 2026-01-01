{ ... }:
{
  programs.fastfetch.enable = true;

  xdg.configFile."fastfetch/config.jsonc".text = ''
    {
      "modules": [
        "OS",
        "Kernel",
        "Uptime",
        "CPU",
        "Memory",
        "GPU",
        "Shell",
        "Terminal"
      ]
    }
  '';
}
