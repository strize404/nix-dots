{
  programs.fastfetch = {
    enable = true;
    settings =
      let
        header = color: text: { type = "custom"; format = text; outputColor = color; };
        footer = color: header color "└──────────────────────────────────────────────────────┘";
      in
      {
        "$schema" = "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json";

        display = {
          separator = " ";
          key.width = 16;
        };

        modules = [
          "break"
          { type = "title"; format = "{user-name}@{host-name}"; }
          (header "green" "┌────────────────────── Hardware ──────────────────────┐")
          { type = "host"; key = "├─ 󰌢 Host"; keyColor = "green"; }
          { type = "cpu"; key = "├─ 󰍛 CPU"; keyColor = "green"; format = "{name}"; }
          { type = "gpu"; key = "├─ 󰢮 GPU"; keyColor = "green"; format = "{name}"; }
          { type = "memory"; key = "├─ 󰑭 Memory"; keyColor = "green"; }
          (footer "green")
          "break"
          (header "yellow" "┌────────────────────── Software ──────────────────────┐")
          { type = "os"; key = "├─ 󱄅 OS"; keyColor = "yellow"; }
          { type = "kernel"; key = "├─  Kernel"; keyColor = "yellow"; }
          { type = "packages"; key = "├─ 󰏖 Packages"; keyColor = "yellow"; }
          { type = "shell"; key = "├─  Shell"; keyColor = "yellow"; }
          { type = "terminal"; key = "├─  Terminal"; keyColor = "yellow"; }
          { type = "command"; key = "├─ 󰃭 OS Age"; keyColor = "yellow"; text = "echo $(( ($(date +%s) - $(stat -c %W /)) / 86400 )) days"; }
          { type = "command"; key = "├─ 󰜉 Gens"; keyColor = "yellow"; text = "readlink /nix/var/nix/profiles/system | cut -d- -f2"; }
          { type = "uptime"; key = "├─ 󰅐 Uptime"; keyColor = "yellow"; }
          (footer "yellow")
          "break"
          (header "blue" "┌────────────────────── Desktop ───────────────────────┐")
          { type = "de"; key = "├─ 󰧨 DE"; keyColor = "blue"; }
          { type = "lm"; key = "├─ 󰍂 LM"; keyColor = "blue"; }
          { type = "wm"; key = "├─  WM"; keyColor = "blue"; }
          { type = "wmtheme"; key = "├─ 󰉼 Theme"; keyColor = "blue"; }
          { type = "media"; key = "├─ 󰝚 Media"; keyColor = "blue"; format = "{title} - {artist}"; }
          (footer "blue")
          { type = "colors"; symbol = "circle"; paddingLeft = 20; }
          "break"
        ];
      };
  };
}
