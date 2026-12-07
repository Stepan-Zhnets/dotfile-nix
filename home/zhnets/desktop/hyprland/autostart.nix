{ lib, pkgs, ... }:
let commands = [ "waybar" "nm-applet --indicator" "blueman-applet" "${pkgs.kdePackages.polkit-kde-agent}/libexec/polkit-kde-authentication-agent-1" ];
    lua = lib.generators.mkLuaInline;
in {
  wayland.windowManager.hyprland.settings = {
    env._args = [ "XCURSOR_SIZE" "36" ];
    on._args = [ "hyprland.start" (lua ("function()\n" + lib.concatMapStringsSep "\n" (cmd: "hl.exec_cmd(" + builtins.toJSON cmd + ")") commands + "\nend")) ];
  };
}
