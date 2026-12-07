{ settings, ... }:
let c = import ../palette.nix { inherit (settings) theme; };
in {
  wayland.windowManager.hyprland.settings.config = {
    general = {
      gaps_in = 5; gaps_out = 10; border_size = 3;
      col = { active_border = { colors = [ "rgba(${c.border1}ff)" "rgba(${c.border2}ff)" ]; angle = 90; }; inactive_border = "rgba(${c.inactive}ff)"; };
      resize_on_border = false; allow_tearing = false; layout = "dwindle";
    };
    decoration = { rounding = 10; active_opacity = 1.0; inactive_opacity = 1.0; blur = { enabled = true; size = 8; passes = 1; vibrancy = 0.1696; }; };
    dwindle.preserve_split = true;
  };
}
