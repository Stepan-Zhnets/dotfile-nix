{ config, settings, ... }:
let c = import ../palette.nix { inherit (settings) theme; }; inherit (config.lib.formats.rasi) mkLiteral;
in {
  programs.rofi.theme = {
    "*" = { background-color = mkLiteral c.bg; foreground-color = mkLiteral c.fg; bg-l = mkLiteral c.surface; };
    window = { border = mkLiteral "5px"; y-offset = mkLiteral "-5px"; border-color = mkLiteral c.fg; };
  };
}
