# Overlay exported by this NUR repository.
final: prev:
let
  fetchedSrc = final.callPackage ./_sources/generated.nix { };
in
{
  blender-npr-port = final.callPackage ./pkgs/blender-npr-port { };
  honk-core = final.callPackage ./pkgs/honk-core { };
  jmcomic-qt = final.callPackage ./pkgs/jmcomic-qt { sources = fetchedSrc.jmcomic-qt; };
  nexacl = final.callPackage ./pkgs/nexacl { sources = fetchedSrc.nexacl; };
  open-orpheus = final.callPackage ./pkgs/open-orpheus { sources = fetchedSrc.open-orpheus; };
}
