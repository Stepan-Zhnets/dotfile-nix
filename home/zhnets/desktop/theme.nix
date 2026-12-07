{ lib, profile, ... }: {
  stylix.targets = {
    hyprland.enable = false;
    waybar.enable = false;
    rofi.enable = false;
  } // lib.optionalAttrs (profile == "main") {
    zed.enable = false;
    cava.enable = false;
    nixvim.enable = false;
  };
}
