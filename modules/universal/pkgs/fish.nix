{ pkgs, ... }:
{
  programs.fish = {
    enable = true;

    shellAliases = {
      nd = "nix develop --command fish";
      ns = "nix-search-tv print | fzf --preview 'nix-search-tv preview {} | bat --color=always --style=plain' --scheme history";
      fv = "fzf -m --preview 'bat --color=always {}' --bind 'enter:become(nvim {+})'";
      fp = "fzf -m --preview 'bat --color=always {}'";
      lt = "eza -T -L1 --icons";
      ltt = "eza -T -L2 --icons";
      lt3 = "eza -T -L3 --icons";
      c = "clear";
      y = "yazi";
      nv = "nvim";
      lg = "lazygit";
      gc = "git clone";
    };

    interactiveShellInit = ''
      set -g fish_key_bindings fish_vi_key_bindings
      set -g fish_greeting

      function nsl
        nix-shell -p $argv --command fish
      end

      for mode in default insert
          bind -M $mode alt-c 'clear; commandline -f repaint'
          bind -M $mode alt-y 'yazi; set fish_bind_mode $fish_bind_mode; commandline -f repaint'
          bind -M $mode alt-l 'lazygit; set fish_bind_mode $fish_bind_mode; commandline -f repaint'
          bind -M $mode alt-v "fzf -m --preview 'bat --color=always {}' --bind 'enter:become(nvim {+})'; set fish_bind_mode $fish_bind_mode; commandline -f repaint"
      end

      atuin init --disable-up-arrow fish | source

      # Start tmux (skip if already inside one)
      if not set -q TMUX
        tmux
      end
    '';
  };

  users.users.strize = {
    shell = pkgs.fish;
  };

  environment.variables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

}
