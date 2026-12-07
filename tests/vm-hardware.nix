{ lib, ... }: {
  boot.initrd.availableKernelModules = [ "virtio_pci" "virtio_blk" "virtio_scsi" "ahci" ];
  fileSystems."/" = { device = "/dev/disk/by-label/nixos"; fsType = "ext4"; };
  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.loader.efi.canTouchEfiVariables = lib.mkForce false;
  boot.loader.grub = { enable = true; device = "/dev/vda"; };
  virtualisation.vmVariant.virtualisation = { memorySize = 4096; cores = 4; diskSize = 32768; graphics = true; };
}
