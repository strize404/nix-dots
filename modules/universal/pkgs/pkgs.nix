{ pkgs, ... }:

{
  # Enable running of non-nix apps
  programs.nix-ld.enable = true;

  programs.localsend.enable = true;

  services.qbittorrent.enable = true;
  programs.vlc.enable = true;

  environment.systemPackages = with pkgs; [
    rustc
    cargo

    obsidian
    ghostty

    nerd-fonts.fira-code
    nerd-fonts.jetbrains-mono

    # GUI
    glib # themeing
    adw-gtk3 # use command gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3-dark' && gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
    evince # document viewer
    xarchiver # unzip
    loupe # image viewer
    vlc # OG/better video player
  ];
}
