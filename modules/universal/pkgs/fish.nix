{ pkgs, ... }:
{
  programs.fish = {
    enable = true;

    shellAliases = {
      ns  = "nix-search-tv print | fzf --preview 'nix-search-tv preview {}' --scheme history";
      nd  = "nix develop --command fish";
      inv = "nvim $(fzf -m --preview=\"bat --color=always {}\")";
      fzf = "fzf -m --preview=\"bat --color=always {}\"";
      lt  = "eza -T -L1 --icons";
      ltt = "eza -T -L2 --icons";
      lt3 = "eza -T -L3 --icons";
      c   = "clear";
      y   = "yazi";
      nv  = "nvim";
      lg  = "lazygit";
      gc  = "git clone";
    };

    interactiveShellInit = ''
      set -g fish_key_bindings fish_vi_key_bindings
      set -g fish_greeting

      function nsl
        nix-shell -p $argv --command fish
      end

      # disable ctrl-i (tab) binding
      function fish_user_key_bindings
        bind \ci ""
      end

      atuin init --disable-up-arrow fish | source

      # Start tmux (skip if already inside one)
      if not set -q TMUX
        tmux
      end
    '';
  };

  users.users.youruser = {
    shell = pkgs.fish;
    # isNormalUser = true; etc.
  };

  environment.variables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  i18n.defaultLocale = "en_US.UTF-8";
}
