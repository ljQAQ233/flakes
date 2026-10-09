{ lib, ... }:
{
  options.my = {
    wm = lib.mkOption {
      description = "niri or hyprland";
      type = lib.types.str;
    };
  };
}
