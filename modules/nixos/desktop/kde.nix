{ lib, pkgs, profile, settings, ... }: lib.mkIf settings.desktop.plasma {
  services.desktopManager.plasma6.enable = true;
  environment.plasma6.excludePackages = lib.optionals (profile == "base") (with pkgs.kdePackages; [ elisa kate okular gwenview konsole khelpcenter ]);
}
