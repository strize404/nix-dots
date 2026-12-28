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
    audacity
    obs-studio

    krita
    blender
    
    kdePackages.kdenlive
    davinci-resolve

    filmcraft
    effectcraft
    photocraft

    czkawka
    beeper

    inputs.nur-pkgs.packages.${pkgs.stdenv.hostPlatform.system}.lap
    inputs.nur-pkgs.packages.${pkgs.stdenv.hostPlatform.system}.aeri
    inputs.nur-pkgs.packages.${pkgs.stdenv.hostPlatform.system}.audio-relay
    inputs.nur-pkgs.packages.${pkgs.stdenv.hostPlatform.system}.shutter-encoder
    inputs.nur-pkgs.packages.${pkgs.stdenv.hostPlatform.system}.synkopa
    nur.repos.lonerOrz.helium
  ];

  nixpkgs.config.allowUnfree = true;

  home.file = {
  };

  imports = [
    inputs.zen-browser.homeModules.beta
  ];

  programs.zen-browser.enable = true;
  programs = {
    npm.enable = true;
    bun.enable = true;
  };

  home.sessionVariables = {
    # EDITOR = "emacs";
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
