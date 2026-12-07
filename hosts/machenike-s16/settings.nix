let defaults = {
  username = "zhnets";
  hostName = "machenike-s16";
  timeZone = "Europe/Moscow";
  # Existing installation: retain the original state versions.
  systemStateVersion = "24.11";
  homeStateVersion = "25.05";
  configured = false; # installer-generated settings exist
  storageMode = "existing"; # existing | disko (persistent across profile changes)
  disk = "/dev/disk/by-id/REPLACE-ME";
  intelBusId = "PCI:0:2:0";
  nvidiaBusId = "PCI:1:0:0";
  theme = "gruvbox-dark-medium"; # or catppuccin-mocha
  prime = true;
  hardwareProfile = "machenike"; # machenike | generic (e.g. VM install)
  testHardware = false; # only true in isolated vm-* flake outputs
  desktop = { hyprland = true; plasma = true; defaultSession = "hyprland"; };
  systemdBoot = true; # set false and import your existing GRUB config if migrating GRUB
  networkMode = "none"; # none | zapret | zapret2 | happ
  outboundInterfaces = []; # actual physical interface names required for zapret2
  happInstall = false; # GUI only unless networkMode = "happ"
  main = {
    steam = true;
    docker = true; # root access via docker group; do not grant automatically
    waydroid = true;
    winapps = false; # requires manual upstream installation / Windows VM
    experimentalPackages = false; # old niche packages with unverified dependencies
  };
  monitorNative = true; # false = automatic preferred modes
};
  generated = import ./settings.generated.nix;
  local = import ./settings.local.nix;
in defaults // generated // local // { main = defaults.main // (generated.main or {}) // (local.main or {}); desktop = defaults.desktop // (generated.desktop or {}) // (local.desktop or {}); }
