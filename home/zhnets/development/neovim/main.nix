{ inputs, settings, ... }: {
  imports = [ inputs.nixvim.homeModules.nixvim ];
  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    colorschemes.gruvbox.enable = settings.theme == "gruvbox-dark-medium";
    colorschemes.catppuccin.enable = settings.theme == "catppuccin-mocha";
  };
}
