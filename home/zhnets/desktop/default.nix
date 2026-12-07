{ lib, settings, ... }: {
  imports = [ ./dolphin ./tools.nix ./theme.nix ] ++ lib.optionals settings.desktop.hyprland [
    ./hyprland ./waybar ./rofi ./hyprlock ./hypridle ./hyprpaper ./mako
  ];
}
