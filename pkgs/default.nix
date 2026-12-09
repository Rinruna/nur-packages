# Package set exported by this repository; sources live in ../_sources.
{ pkgs ? import <nixpkgs> { config.allowUnfree = true; } }:

let
  fetchedSrc = pkgs.callPackage ../_sources/generated.nix { };
in

{
  blender-npr-port = pkgs.callPackage ./blender-npr-port { };
  honk-core = pkgs.callPackage ./honk-core { };
  jmcomic-qt = pkgs.callPackage ./jmcomic-qt { sources = fetchedSrc.jmcomic-qt; };
  nexacl = pkgs.callPackage ./nexacl { sources = fetchedSrc.nexacl; };
  open-orpheus = pkgs.callPackage ./open-orpheus { sources = fetchedSrc.open-orpheus; };
}
