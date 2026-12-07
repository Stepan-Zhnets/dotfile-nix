{ inputs, ... }:
let
  settings = import ../hosts/machenike-s16/settings.nix;
  mkHost = profile: effective: inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    specialArgs = { inherit inputs profile; settings = effective; };
    modules = [
      inputs.disko.nixosModules.disko
      inputs.home-manager.nixosModules.home-manager
      inputs.stylix.nixosModules.stylix
      ../hosts/machenike-s16
      { environment.etc."dotfiles-profile".text = profile; }
    ];
  };
  vm = theme: settings // {
    hardwareProfile = "generic"; testHardware = true; prime = false; monitorNative = false;
    storageMode = "existing"; systemdBoot = false;
    networkMode = "none"; happInstall = false;
    username = "testuser"; systemStateVersion = "26.11"; homeStateVersion = "26.11";
    desktop = { hyprland = true; plasma = true; defaultSession = "hyprland"; };
    inherit theme;
  };
in {
  flake.nixosConfigurations = {
    main = mkHost "main" (settings // { testHardware = false; });
    base = mkHost "base" (settings // { testHardware = false; });
    vm-base-gruvbox = mkHost "base" (vm "gruvbox-dark-medium");
    vm-base-catppuccin = mkHost "base" (vm "catppuccin-mocha");
    vm-main-gruvbox = mkHost "main" (vm "gruvbox-dark-medium");
    vm-main-catppuccin = mkHost "main" (vm "catppuccin-mocha");
  };
}
