{
  pkgs,
  ...
}:
{
  home.packages = with pkgs; [
    cmcl
    prismlauncher
    steam
  ];
}
