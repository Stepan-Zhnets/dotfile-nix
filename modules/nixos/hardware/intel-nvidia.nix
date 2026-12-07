{ config, lib, pkgs, settings, ... }:
lib.mkIf (settings.hardwareProfile == "machenike") {
  hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

  # Alder Lake-H iGPU is commonly 00:02.0 and the RTX dGPU commonly 01:00.0.
  # Confirm with `lspci -Dnn | grep -E 'VGA|3D|Display'` before rebuilding.
  # Convert 0000:00:02.0 -> PCI:0:2:0 and 0000:01:00.0 -> PCI:1:0:0.
  services.xserver.videoDrivers = [ "modesetting" "nvidia" ];
  hardware.graphics.extraPackages = [
    pkgs.intel-media-driver
  ];

  hardware.nvidia = {
    open = true;
    modesetting.enable = true;
    powerManagement.enable = true;
    nvidiaSettings = true;

    prime = {
      offload.enable = settings.prime;
      offload.enableOffloadCmd = settings.prime;
      intelBusId = settings.intelBusId;
      nvidiaBusId = settings.nvidiaBusId;
    };
  };
}
