{
  pkgs,
  ...
}:
{
  home.packages = with pkgs; [
    cmcl
    prismlauncher
    steam
    osu-lazer-bin
  ];
}
