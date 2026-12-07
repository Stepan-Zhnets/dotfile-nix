{ pkgs, ... }: {
  programs.rofi = {
    font = "DejaVu Sans Mono 10"; location = "bottom";
    terminal = "${pkgs.alacritty}/bin/alacritty";
    extraConfig = { modi="combi,drun,window"; combi-modi="drun,window"; show-icons=true;
      drun-display-format="{icon} {name}"; disable-history=false; hide-scrollbar=true;
      display-drun="Apps"; display-window="Window"; };
  };
}
