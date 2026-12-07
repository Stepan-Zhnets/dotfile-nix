{ settings, ... }:
let colors = if settings.theme == "catppuccin-mocha" then [ "#6c7086" "#585b70" "#45475a" "#313244" "#1e1e2e" "#181825" "#11111b" ] else [ "#928374" "#7c6f64" "#665c54" "#504945" "#3c3836" "#282828" "#1d2021" ];
in { programs.cava.settings.color = { gradient = 1; gradient_count = 7; } // builtins.listToAttrs (builtins.genList (i: { name = "gradient_color_${toString (i + 1)}"; value = "'${builtins.elemAt colors i}'"; }) 7); }
