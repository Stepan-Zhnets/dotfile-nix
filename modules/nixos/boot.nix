{ lib, settings, ... }: {
  boot.loader.systemd-boot = { enable = lib.mkDefault settings.systemdBoot; configurationLimit = 10; };
  boot.loader.efi.canTouchEfiVariables = lib.mkDefault settings.systemdBoot;
}
