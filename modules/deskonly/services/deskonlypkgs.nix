{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [

    cargo

    ddcutil
    pavucontrol

  ];
}
