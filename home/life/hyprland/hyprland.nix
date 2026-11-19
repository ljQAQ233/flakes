{
  lib,
  pkgs,
  config,
  ...
}:
{
  config = lib.mkIf (config.my.wm == "hyprland") {
    home.packages = with pkgs; [
      helvum
      brightnessctl
      catppuccin-cursors
    ];
    home.pointerCursor = {
      name = "Catppuccin-Mocha-Dark-Cursors";
      package = pkgs.catppuccin-cursors.mochaDark;
      size = 24;
    };
    xdg.configFile."hypr/hyprland.lua".source = ./hyprland.lua;
  };
}
