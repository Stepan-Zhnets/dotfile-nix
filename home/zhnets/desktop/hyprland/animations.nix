{ ... }: {
  wayland.windowManager.hyprland.settings = {
    config.animations.enabled = true;
    curve = { _args = [ "myBezier" { type = "bezier"; points = [ [ 0.05 0.9 ] [ 0.1 1.05 ] ]; } ]; };
    animation = map (a: { enabled = true; bezier = "default"; } // a) [
      { leaf = "windows"; speed = 7; bezier = "myBezier"; }
      { leaf = "windowsOut"; speed = 7; style = "popin 80%"; }
      { leaf = "border"; speed = 10; }
      { leaf = "borderangle"; speed = 8; }
      { leaf = "fade"; speed = 7; }
      { leaf = "workspaces"; speed = 6; }
    ];
  };
}
