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

    pixieditor
    krita
    # gimp
    
    blender
    # godot

    # freecad
    # kicad
    # qgis
    
    kdePackages.kdenlive
    davinci-resolve

    beeper
    nur.repos.lonerOrz.helium
    inputs.ytm-rs.packages.${pkgs.system}.default
    #nur.repos.AusCyber.zen-browser
  ];

  nixpkgs.config.allowUnfree = true;

  home.file = {
  };

  imports = [
    inputs.zen-browser.homeModules.beta
    #inputs.zen-browser.homeModules.twilight
    #inputs.zen-browser.homeModules.twilight-official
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
