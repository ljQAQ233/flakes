{ pkgs, ... }: {
  config = {
    home.packages = [ pkgs.lazygit ];
    xdg.configFile."lazygit/config.yml".source = ./lazygit.yml;
  };
}
