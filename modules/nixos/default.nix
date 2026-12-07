{ lib, profile, ... }: {
  imports = [
    ./audio.nix
    ./base-tools.nix
    ./bluetooth.nix
    ./boot.nix
    ./desktop/hyprland.nix
    ./desktop/kde.nix
    ./desktop/sddm.nix
    ./firmware.nix
    ./fonts.nix
    ./hardware/intel-nvidia.nix
    ./locale.nix
    ./networking.nix
    ./nix.nix
    ./polkit.nix
    ./power.nix
    ./printing.nix
    ./services/happ.nix
    ./services/network-mode.nix
    ./services/zapret.nix
    ./services/zapret2.nix
    ./shell.nix
    ./storage.nix
    ./stylix.nix
  ] ++ lib.optionals (profile == "main") [ ./main ];
}
