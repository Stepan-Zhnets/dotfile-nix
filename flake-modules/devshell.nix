{ inputs, ... }:
{
  perSystem = { pkgs, system, ... }: {
    formatter = pkgs.alejandra;

    packages.disko = inputs.disko.packages.${system}.disko;

    devShells.default = pkgs.mkShell {
      packages = with pkgs; [
        alejandra
        deadnix
        git
        jq
        nil
        nixd
        shellcheck
        statix
      ];
      shellHook = ''
        echo "Machenike S16 NixOS dev shell"
        echo "Run: nix flake check"
      '';
    };
  };
}
