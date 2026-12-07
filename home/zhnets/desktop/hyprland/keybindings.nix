{ lib, ... }:
let
  lua = lib.generators.mkLuaInline;
  bind = key: action: opts: { _args = [ key (lua action) opts ]; };
  simple = key: action: bind key action {};
  exec = key: cmd: opts: bind key ("hl.dsp.exec_cmd(" + builtins.toJSON cmd + ")") opts;
  mod = "SUPER + ";
  directions = [ "left" "right" "up" "down" ];
  resize = [ { dir = "left"; x = -60; y = 0; } { dir = "right"; x = 60; y = 0; } { dir = "up"; x = 0; y = -60; } { dir = "down"; x = 0; y = 60; } ];
  media = [
    { key = "XF86AudioRaiseVolume"; cmd = "pamixer -i 5"; repeating = true; }
    { key = "XF86AudioLowerVolume"; cmd = "pamixer -d 5"; repeating = true; }
    { key = "XF86AudioMute"; cmd = "pamixer -t"; repeating = false; }
    { key = "XF86AudioMicMute"; cmd = "pamixer --default-source -t"; repeating = false; }
    { key = "XF86MonBrightnessDown"; cmd = "brightnessctl set 5%-"; repeating = true; }
    { key = "XF86MonBrightnessUp"; cmd = "brightnessctl set +5%"; repeating = true; }
  ];
in {
  wayland.windowManager.hyprland.settings.bind = [
    (exec (mod + "Q") "alacritty" {})
    (simple (mod + "C") "hl.dsp.window.close()")
    (simple (mod + "M") "hl.dsp.exit()")
    (exec (mod + "E") "dolphin" {})
    (exec (mod + "Y") "alacritty -e yazi" {})
    (simple (mod + "V") ''hl.dsp.window.float({action="toggle"})'')
    (simple (mod + "P") "hl.dsp.window.pseudo()")
    (simple (mod + "J") ''hl.dsp.layout("togglesplit")'')
    (exec (mod + "R") "rofi -show drun" {})
    (exec (mod + "L") "wlogout" {})
    (exec (mod + "SHIFT + S") ''grim -g "$(slurp)" - | wl-copy'' {})
    (simple (mod + "mouse_down") ''hl.dsp.focus({workspace="e+1"})'')
    (simple (mod + "mouse_up") ''hl.dsp.focus({workspace="e-1"})'')
    (exec (mod + "F3") "brightnessctl -d '*::kbd_backlight' set +33%" {})
    (exec (mod + "F2") "brightnessctl -d '*::kbd_backlight' set 33%-" {})
  ] ++ lib.concatMap (dir: [
    (simple (mod + dir) ''hl.dsp.focus({direction="${dir}"})'')
    (simple (mod + "SHIFT + " + dir) ''hl.dsp.window.swap({direction="${dir}"})'')
  ]) directions ++ map (v: simple (mod + "CTRL + " + v.dir) "hl.dsp.window.resize({x=${toString v.x},y=${toString v.y},relative=true})") resize
  ++ lib.concatMap (n: let key = if n == 10 then "0" else toString n; in [
    (simple (mod + key) "hl.dsp.focus({workspace=${toString n}})")
    (simple (mod + "CTRL + " + key) "hl.dsp.window.move({workspace=${toString n},follow=false})")
  ]) (lib.range 1 10)
  ++ map (m: exec m.key m.cmd { locked = true; inherit (m) repeating; }) media;
}
