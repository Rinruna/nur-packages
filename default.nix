# Packages and NUR metadata exported by this repository.
{ pkgs ? import <nixpkgs> { config.allowUnfree = true; } }:

(import ./pkgs { inherit pkgs; }) // {
  nixosModules.honk = ./modules/honk.nix;
  overlays.default = import ./overlay.nix;
}
