{ pkgs, ... }: {
  home.packages = with pkgs; [ brightnessctl grim slurp wl-clipboard playerctl pavucontrol networkmanagerapplet pamixer wlogout ];
}
