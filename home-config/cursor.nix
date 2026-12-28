{ pkgs, ... }:

{

  home.pointerCursor = {
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice-Right";
    size = 12;
    gtk.enable = true;
    x11.enable = true;
  };

}

