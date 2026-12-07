{ config, lib, pkgs, inputs, settings, profile, ... }:
{
  imports = [
    ../../modules/nixos
  ] ++ (if settings.testHardware then [ ../../tests/vm-hardware.nix ] else [ ./hardware-configuration.nix ./local-system.nix ]) ++ lib.optionals (settings.storageMode == "disko") [ ./disk-config.nix ];

  assertions = [
    { assertion = builtins.elem settings.storageMode [ "existing" "disko" ]; message = "Invalid storageMode."; }
    { assertion = settings.storageMode != "disko" || settings.systemdBoot; message = "The supplied Disko layout requires systemd-boot/UEFI."; }
  ];
  networking.hostName = settings.hostName;
  time.timeZone = settings.timeZone;
  users.users.${settings.username} = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    shell = pkgs.fish;
  };
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "hm-backup-26.11";
    extraSpecialArgs = { inherit inputs settings profile; };
    users.${settings.username} = import ../../home/zhnets;
  };
  system.stateVersion = settings.systemStateVersion;
}
