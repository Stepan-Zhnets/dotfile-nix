{ pkgs, settings, ... }:
{
  stylix = {
    enable = true;
    image = ../../assets/wallpaper.png;
    polarity = "dark";
    opacity.terminal = 0.9;
    base16Scheme = "${pkgs.base16-schemes}/share/themes/${settings.theme}.yaml";

    fonts = {
      monospace = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrainsMono Nerd Font";
      };
      sansSerif = {
        package = pkgs.noto-fonts;
        name = "Noto Sans";
      };
      serif = {
        package = pkgs.noto-fonts;
        name = "Noto Serif";
      };
      sizes = {
        applications = 10;
        desktop = 10;
        popups = 10;
        terminal = 12;
      };
    };
  };
}
