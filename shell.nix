{ pkgs ? import <nixpkgs> { } }:
pkgs.mkShell {
  packages = with pkgs; [
    bash
    coreutils
    git
    jq
  ];
}
