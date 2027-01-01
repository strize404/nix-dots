{ pkgs, ... }:

{
  # Enable running of non-nix apps
  programs.nix-ld.enable = true;

  programs = { 
    localsend.enable = true;
    vlc.enable = true;
  };

  environment.systemPackages = with pkgs; [
    rustc
    cargo
    gcc

    qbittorrent
    obsidian
    ghostty

    nerd-fonts.jetbrains-mono

    # GUI
    evince # document viewer
    xarchiver # unzip
    loupe # image viewer
  ];
}
