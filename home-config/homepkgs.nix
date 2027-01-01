{
  pkgs,
  inputs,
  ...
}:

{

  home.packages = with pkgs; [
    audacity
    obs-studio
    krita

    beeper
    qbittorrent
    obsidian

    inputs.nur-pkgs.packages.${pkgs.stdenv.hostPlatform.system}.aeri
    nur.repos.lonerOrz.helium
  ];

  imports = [
    inputs.zen-browser.homeModules.beta
  ];

  programs.zen-browser.enable = true;
  programs = {
    npm.enable = true;
    bun.enable = true;
  };

  nixpkgs.config.allowUnfree = true;

}
