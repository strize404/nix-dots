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

    czkawka
    beeper
    inputs.ytm-rs.packages.${pkgs.stdenv.hostPlatform.system}.default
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
