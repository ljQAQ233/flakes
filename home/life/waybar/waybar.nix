{
  ...
}:

{
  config = {
    programs.waybar = {
      enable = true;
      systemd.enable = true;
      systemd.targets = [ "niri.service" ];
    };
    xdg.configFile."waybar/config".source = ./waybar.jsonc;
    xdg.configFile."waybar/style.css".source = ./waybar.css;
  };
}
