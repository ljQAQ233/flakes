{
  lib,
  ...
}:
let
  my-config = import ./my-config.nix;
in
{
  options.my.wm = lib.mkOption {
    description = "window manager";
    type = lib.types.enum [
      "niri"
      "hyprland"
    ];
  };

  config.my = my-config;
}
