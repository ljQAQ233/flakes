{
  config,
  lib,
  ...
}:
{
  config = {
    programs.zsh = {
      enable = true;
      oh-my-zsh = {
        enable = true;
        theme = "robbyrussell";
        plugins = [
          "git"
        ];
      };
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
      loginExtra = ''
        if [ -z "$WAYLAND_DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
          exec uwsm start hyprland.desktop
        fi
      '';
      completionInit = "autoload -U compinit && compinit -C";
      initContent = lib.mkMerge [
        (lib.mkAfter ''
          function proxy {
            eval $(mihoro proxy export)
          }
        '')
        (lib.mkAfter "alias n=fastfetch")
        (lib.mkAfter "alias nz='nix-shell --run zsh'")
        (lib.mkAfter "export MANPAGER='nvim +Man\\!'")
        (lib.mkAfter ''
          alias glo="git log --oneline --color=always | fzf --ansi --no-sort --reverse --multi --preview 'git show --color=always {1}'"
        '')
      ];
    };
  };
}
