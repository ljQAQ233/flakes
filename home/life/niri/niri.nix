{
  pkgs,
  ...
}:
{
  config = rec {
    home.packages = with pkgs; [
      helvum
      brightnessctl
      xwayland-satellite
      catppuccin-cursors
    ];
    home.pointerCursor = {
      enable = true;
      name = "catppuccin-mocha-dark-cursors";
      package = pkgs.catppuccin-cursors.mochaDark;
      size = 32;
    };
    xdg.configFile."niri/config.kdl".source = ./config.kdl;
    xdg.configFile."niri/config".source = ./config;
    xdg.configFile."niri/autogen/cursor-theme.kdl".text = ''
      cursor {
        xcursor-theme "${home.pointerCursor.name}"
        xcursor-size ${toString home.pointerCursor.size}
      }
    '';
  };
}
