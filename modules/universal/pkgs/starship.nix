{
  programs.starship = {
    enable = true;
    enableFishIntegration = true;

    settings = {
      directory.home_symbol = "󱄅";

      character = {
        success_symbol = "[i ➜](bold green)"; # insert mode
        error_symbol = "[❗➜](bold red)"; # failed cmd
        vimcmd_symbol = "[n ➜](bold yellow)";
        vimcmd_replace_one_symbol = "[r ➜](bold purple)";
        vimcmd_replace_symbol = "[R ➜](bold purple)";
        vimcmd_visual_symbol = "[V ➜](bold blue)";
      };
    };
  };
}
