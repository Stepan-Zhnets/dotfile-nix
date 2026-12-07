{ settings, ... }:
let c = import ../palette.nix { inherit (settings) theme; };
in {
  programs.waybar.style = ''
    * { border: none; border-radius: 25px; font-family: "JetBrainsMono Nerd Font"; font-size: 14px; }
    window#waybar { background: transparent; color: ${c.fg}; }
    window#waybar.hidden { opacity: 0.2; }
    .modules { margin: 0 5px; }
    .module { background: ${c.surface}; color: ${c.fg}; padding: 0 8px; margin: 3px 2px; border-radius: 25px; }
    .module:hover { background: ${c.hover}; }
    #workspaces { margin-right: 8px; border: 2px solid ${c.fg}; border-radius: 50px; background: ${c.surface}; }
    #workspaces button { transition: none; color: ${c.fg}; background: transparent; padding: 5px; font-size: 18px; }
    #workspaces button.persistent { font-size: 12px; }
    #workspaces button:hover { color: ${c.surface}; background: ${c.hover}; }
    #workspaces button.active { background: ${c.fg}; color: ${c.hover}; border-radius: inherit; }
    #language { padding-left: 16px; padding-right: 8px; border: 2px solid ${c.fg}; border-radius: 50px 0 0 50px; }
    #keyboard-state { margin-right: 8px; padding-right: 16px; border: 2px solid ${c.fg}; border-radius: 0 50px 50px 0; }
    #clock, #battery, #cpu, #pulseaudio, #backlight, #tray { background: ${c.surface}; color: ${c.fg}; padding: 0 10px; margin: 3px 2px; border: 2px solid ${c.fg}; border-radius: 25px; }
  '';
}
