{ ... }: {
  nix.settings = { experimental-features = [ "nix-command" "flakes" ]; auto-optimise-store = true; max-jobs = "auto"; };
  nix.gc = { automatic = false; };
  nixpkgs.config.allowUnfree = true;
}
