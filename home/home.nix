{
  inputs,
  config,
  pkgs,
  lib,
  ...
}:
let
  USER = "maouai233";
  HOME = "/home/${USER}";
in
{
  nixpkgs = {
    overlays = [
      inputs.self.overlays.additions
      inputs.self.overlays.overrides
      inputs.self.overlays.stable-pkgs
    ];
    # Allow limited unfree softwares
    config = {
      allowUnfreePredicate =
        pkg:
        builtins.elem (lib.getName pkg) [
          "fcitx5-pinyin-moegirl"
          "sublime-merge"
          "qq"
          "vscode"
          "todesk"
          "wpsoffice"
          "steam"
          "steam-unwrapped"
          "osu-lazer-bin"
        ];
    };
  };

  home.username = USER;
  home.homeDirectory = HOME;

  # Dir configurations
  # Check the result by `$ xdg-user-dir DESKTOP`
  xdg.userDirs =
    let
      SYS = "${HOME}/sys";
    in
    {
      enable = true;
      package = pkgs.xdg-user-dirs;
      createDirectories = true;
      setSessionVariables = true;
      desktop = "${SYS}/desktop";
      documents = "${SYS}/documents";
      download = "${SYS}/download";
      music = "${SYS}/music";
      pictures = "${SYS}/pictures";
      videos = "${SYS}/videos";
      publicShare = "${SYS}/public";
      templates = "${SYS}/templates";
      extraConfig = {
        MISC = "${SYS}/misc";
      };
    };
  home.sessionVariables = {
    WALLPAPERS = config.xdg.userDirs.pictures + "/wallpaper";
    JAVA_TOOL_OPTIONS = "-Dflatlaf.uiScale=1.6";
  };

  xdg.portal.enable = true;
  xdg.portal.config.common.default = "*";
  xdg.portal.extraPortals = [
    pkgs.xdg-desktop-portal-gtk
    (lib.mkIf (config.my.wm == "hyprland") pkgs.xdg-desktop-portal-hyprland)
  ];

  imports = [
    ./zsh.nix
    ./life/life.nix
    ./devel/agent.nix
    ./devel/devel.nix
    ./devel/lazygit.nix
    ./devel/proxy.nix
    ./bili.nix
  ];

  home.packages = with pkgs; [
    fzf
    tree
    htop
    imv
    go-musicfox
    flameshot
    qq
    zip
    ffmpeg
    wf-recorder
    # useful and simple on Linux :)
    wpsoffice
  ];

  services.kd.enable = true;
  services.awww.enable = true;
  services.opencode = {
    enable = true;
    password = "q";
  };

  programs.obs-studio = {
    enable = true;
    plugins = [ ];
    package = pkgs.obs-studio;
  };

  # This value determines the Home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new Home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update Home Manager without changing this value. See
  # the Home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "25.11";

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
