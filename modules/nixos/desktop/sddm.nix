{ settings, ... }: {
  services.displayManager = {
    sddm.enable = true;
    sddm.wayland.enable = true;
    defaultSession = settings.desktop.defaultSession;
  };
  assertions = [{
    assertion = (settings.desktop.hyprland && settings.desktop.defaultSession == "hyprland") || (settings.desktop.plasma && settings.desktop.defaultSession == "plasma");
    message = "Choose an enabled default desktop (hyprland or plasma).";
  }];
}
