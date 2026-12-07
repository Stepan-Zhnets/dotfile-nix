{ pkgs, lib, settings, ... }: lib.mkIf settings.desktop.hyprland {
  security.pam.services.hyprlock = {};
  programs.hyprland = { enable = true; xwayland.enable = true; };
  xdg.portal.enable = true;
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  environment.systemPackages = [ pkgs.kdePackages.polkit-kde-agent ];
}
