{
  description = "The Humble Hypertext Transfer Protocol Parser";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
  };

  outputs = {
    nixpkgs,
    flake-parts,
    ...
  } @ inputs:
    flake-parts.lib.mkFlake {inherit inputs;} {
      systems = nixpkgs.lib.systems.flakeExposed;

      perSystem = {pkgs, ...}: let
        buildInputs = [];
        nativeBuildInputs = with pkgs; [clang-tools];
      in {
        devShells.default = pkgs.mkShell {
          packages = buildInputs ++ nativeBuildInputs;
        };
      };
    };
}
