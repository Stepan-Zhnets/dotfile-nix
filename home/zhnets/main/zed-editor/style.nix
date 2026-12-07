{ settings, ... }: { programs.zed-editor.userSettings = {
  theme = if settings.theme == "catppuccin-mocha" then { mode = "system"; light = "Catppuccin Latte"; dark = "Catppuccin Mocha"; } else { mode = "system"; light = "Gruvbox Light Soft"; dark = "Gruvbox Dark Soft"; };
  show_whitespaces = "all"; ui_font_size = 16; buffer_font_size = 16;
}; }
