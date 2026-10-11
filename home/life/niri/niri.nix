{
  pkgs,
  ...
}:
{
  config = {
    home.packages = with pkgs; [
      catppuccin-cursors
    ];
    home.pointerCursor = {
      name = "catppuccin-mocha-dark-cursors";
      package = pkgs.catppuccin-cursors.mochaDark;
      size = 24;
    };
    xdg.configFile."niri/config.kdl".source = ./config.kdl;
    xdg.configFile."niri/config".source = ./config;
  };
}
