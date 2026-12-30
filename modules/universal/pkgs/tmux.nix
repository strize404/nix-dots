{ pkgs, lib, ... }:
let
  # Your plugin source, omerxx's fork (not in nixpkgs)
  catppuccin-omerxx = pkgs.tmuxPlugins.mkTmuxPlugin {
    pluginName = "catppuccin";
    version = "unstable";
    src = pkgs.fetchFromGitHub {
      owner = "omerxx";
      repo = "catppuccin-tmux";
      rev = "main"; # better: pin a commit SHA
      hash = "sha256-Ig6+pB8us6YSMHwSRU3sLr9sK+L7kbx2kgxzgmpR920=";
    };
  };
in
{
  programs.tmux = {
    enable = true;
    terminal = "tmux-256color";
    shortcut = "u"; # prefix = C-u
    baseIndex = 1; # also sets pane-base-index
    escapeTime = 0;

    plugins = with pkgs.tmuxPlugins; [
      sensible
      vim-tmux-navigator
      catppuccin-omerxx
    ];

    # Plugin variables must be set before the plugins load
    extraConfigBeforePlugins = ''
      set -g @vim_navigator_mapping_left "C-Left C-h"
      set -g @vim_navigator_mapping_right "C-Right C-l"
      set -g @vim_navigator_mapping_up "C-k"
      set -g @vim_navigator_mapping_down "C-j"
      set -g @vim_navigator_mapping_prev ""

      set -g @catppuccin_window_left_separator ""
      set -g @catppuccin_window_right_separator " "
      set -g @catppuccin_window_middle_separator " █"
      set -g @catppuccin_window_number_position "right"
      set -g @catppuccin_window_default_fill "number"
      set -g @catppuccin_window_default_text "#W"
      set -g @catppuccin_window_current_fill "number"
      set -g @catppuccin_window_current_text "#W#{?window_zoomed_flag,(),}"
      set -g @catppuccin_status_modules_right "directory date_time"
      set -g @catppuccin_status_modules_left "session"
      set -g @catppuccin_status_left_separator  " "
      set -g @catppuccin_status_right_separator " "
      set -g @catppuccin_status_right_separator_inverse "no"
      set -g @catppuccin_status_fill "icon"
      set -g @catppuccin_status_connect_separator "no"
      set -g @catppuccin_directory_text "#{b:pane_current_path}"
      set -g @catppuccin_date_time_text "%H:%M"
    '';

    # No NixOS options exist for these
    extraConfig = ''
      set -as terminal-features ",xterm-ghostty:RGB"
      set -g mouse on
      bind C-u send-prefix   # overrides the module's C-u C-u = last-window
      set -g renumber-windows on
      set -g set-clipboard on
      set -g status-position top
      set -g pane-active-border-style 'fg=magenta,bg=default'
      set -g pane-border-style 'fg=brightblack,bg=default'
    '';
  };
}
