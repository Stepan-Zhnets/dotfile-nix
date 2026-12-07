# DESTRUCTIVE when passed to Disko in disko mode. Use only for a new installation.
{ ... }:
let settings = import ./settings.nix; in {
  disko.devices.disk.main = {
    type = "disk";
    device = assert settings.disk != "/dev/disk/by-id/REPLACE-ME"; settings.disk;
    content = {
      type = "gpt";
      partitions = {
        ESP = { size = "1G"; type = "EF00"; content = {
          type = "filesystem"; format = "vfat"; mountpoint = "/boot";
          mountOptions = [ "umask=0077" ];
        }; };
        swap = { size = "8G"; content.type = "swap"; };
        root = { size = "100%"; content = {
          type = "btrfs"; extraArgs = [ "-f" ];
          subvolumes = {
            "@root" = { mountpoint = "/"; mountOptions = [ "compress=zstd" "noatime" ]; };
            "@home" = { mountpoint = "/home"; mountOptions = [ "compress=zstd" "noatime" ]; };
            "@nix" = { mountpoint = "/nix"; mountOptions = [ "compress=zstd" "noatime" ]; };
            "@log" = { mountpoint = "/var/log"; mountOptions = [ "compress=zstd" "noatime" ]; };
          };
        }; };
      };
    };
  };
}
