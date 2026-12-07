{
  description = "Machenike S16 — NixOS 26.11 / Main + Base";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim = {
      url = "github:nix-community/nixvim/nixos-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Match the Stylix release branch to NixOS/Home Manager 26.11.
    # Keep nixpkgs aligned and update all inputs together via `nix flake update`.
    stylix = {
      url = "github:nix-community/stylix/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Unofficial NixOS packaging for Happ. TUN mode enables a privileged daemon;
    # the module is imported only when selected in settings.nix.
    happ-nixos-src = {
      url = "github:MrShitFox/happ-nixos";
      flake = false;
    };
  };

  outputs = inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "x86_64-linux" ];
      imports = [
        ./flake-modules/nixos-configurations.nix
        ./flake-modules/devshell.nix
      ];
    };
}
