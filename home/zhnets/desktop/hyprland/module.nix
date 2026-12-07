{ ... }: {
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
    package = null;
    portalPackage = null;
    systemd.variables = [ "--all" ];
  };
}
