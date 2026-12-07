{ pkgs, ... }: { environment.systemPackages = with pkgs; [ curl pciutils btrfs-progs ]; }
