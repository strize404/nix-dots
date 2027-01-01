{ pkgs, ... }:

{
  # Enable running of non-nix apps
  programs.nix-ld.enable = true;

  programs = { 
    localsend.enable = true;
  };

  environment.systemPackages = with pkgs; [
    rustc
    cargo
    gcc

    ghostty

    nerd-fonts.jetbrains-mono

    # GUI
    xarchiver # unzip
    evince # document viewer
    loupe # image viewer
    celluloid # video player
  ];
}
