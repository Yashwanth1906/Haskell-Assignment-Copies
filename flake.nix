{
  description = "GHC environment for Juspay Haskell intro course";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.05";
    flake-parts.url = "github:hercules-ci/flake-parts";
    haskell-flake.url = "github:srid/haskell-flake";
  };
  outputs = inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      imports = [ inputs.haskell-flake.flakeModule ];
      perSystem = { config, self', pkgs, ... }: {
        haskellProjects.default = {
          basePackages = pkgs.haskell.packages.ghc928;  # Juspay uses GHC 9.2
        };
      };
    };
}
