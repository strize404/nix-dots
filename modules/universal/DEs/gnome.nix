{ pkgs, ... }:

{
  # Enable the GNOME Display Manager
  services = {
    displayManager.gdm.enable = true;
    gnome.gnome-keyring.enable = true;
    gnome.glib-networking.enable = true;
  };

}
