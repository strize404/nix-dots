{
  config,
  pkgs,
  inputs,
  ...
}:

{
  home.username = "strize";
  home.homeDirectory = "/home/strize";

  # You should not change this value
  home.stateVersion = "25.05";

  home.packages = with pkgs; [

    blender

    kdePackages.kdenlive
    davinci-resolve

    filmcraft
    effectcraft
    photocraft

    czkawka

    inputs.nur-pkgs.packages.${pkgs.stdenv.hostPlatform.system}.lap
    inputs.nur-pkgs.packages.${pkgs.stdenv.hostPlatform.system}.audio-relay
    inputs.nur-pkgs.packages.${pkgs.stdenv.hostPlatform.system}.shutter-encoder
  ];

  home.file = {
  };

  home.sessionVariables = {
    # EDITOR = "emacs";
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
