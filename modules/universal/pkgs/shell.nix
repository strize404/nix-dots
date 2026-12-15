{ pkgs, ... }:

{
  #make neovim the default editor
  programs = {
    neovim = {
      enable = true;
      defaultEditor = true;
    };

    bat.enable = true;
    starship.enable = true;
    zoxide.enable = true;
    yazi.enable = true;
    lazygit.enable = true;

  };

  environment.systemPackages = with pkgs; [
    wget atuin eza fd fzf ripgrep btop

    systemctl-tui unzip

    nix-search-tv
  ];
}
