{ lib, settings, ... }: {
  wayland.windowManager.hyprland.settings.monitor = [
    { output = ""; mode = "preferred"; position = "auto"; scale = 1; }
  ] ++ lib.optionals settings.monitorNative [
    { output = "eDP-1"; mode = "1920x1200@165"; position = "auto"; scale = 1; }
    { output = "HDMI-A-1"; mode = "2560x1440@59.95"; position = "auto"; scale = 1; }
  ];
}
