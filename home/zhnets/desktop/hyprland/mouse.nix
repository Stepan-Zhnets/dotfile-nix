{ lib, ... }: {
  wayland.windowManager.hyprland.settings.bind = map (entry: {
    _args = [ entry.key (lib.generators.mkLuaInline entry.action) { mouse = true; } ];
  }) [
    { key = "SUPER + mouse:272"; action = "hl.dsp.window.drag()"; }
    { key = "SUPER + mouse:273"; action = "hl.dsp.window.resize()"; }
  ];
}
