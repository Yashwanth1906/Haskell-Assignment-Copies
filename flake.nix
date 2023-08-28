{
  description = "GHC environment for Juspay Haskell intro course";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/af8cd5ded7735ca1df1a1174864daab75feeb64a";
    flake-parts.url = "github:hercules-ci/flake-parts/8e8d955c22df93dbe24f19ea04f47a74adbdc5ec";
    systems.url = "github:nix-systems/default/da67096a3b9bf56a91d16901293e51ba5b49a27e";
  };
  outputs = inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      systems = import inputs.systems;
      perSystem = { self', pkgs, ... }: {
        devShells.default = pkgs.mkShell {
          name = "haskell";
          nativeBuildInputs = with pkgs; [
            zlib
            (haskell.packages.ghc928.ghcWithPackages
              (pkgs: with pkgs; [ cabal-install ghcid hlint haskell-language-server random directory ]))
          ];
        };
      };
    };
}
