# nur-packages

**Rinruna's personal [NUR](https://github.com/nix-community/NUR) repository**

[![Build](https://github.com/Rinruna/nur-packages/actions/workflows/build.yml/badge.svg?branch=main)](https://github.com/Rinruna/nur-packages/actions/workflows/build.yml)
[![Cachix Cache](https://img.shields.io/badge/cachix-rinruna-blue.svg)](https://rinruna.cachix.org)

## Packages

See https://nur.nix-community.org/repos/rinruna/

| Package | x86_64-linux | aarch64-linux | aarch64-darwin |
| --- | :---: | :---: | :---: |
| [`blender-npr-port`](https://github.com/bb-yi/blender) | ✅ (DLSS, unfree) | ✅ | ✅ |
| [`doona-web`](https://github.com/Zakkaus/doona) | ✅ | ✅ | — |
| [`honk-core`](https://github.com/daeuniverse/honk) | ✅ | ✅ | — |
| [`jmcomic-qt`](https://github.com/tonquer/JMComic-qt) | ✅ | — | — |
| [`nexacl`](https://github.com/Nexa-MC/NexaCL) | ✅ | — | — |
| [`open-orpheus`](https://github.com/YUCLing/open-orpheus) | ✅ | ✅ | — |

## NixOS module

The flake exports the packages as an overlay and the honk service as a module.
The service defaults to `pkgs.honk-core`, so the overlay must be applied to the
same `pkgs` that evaluates the module.

### Add the flake input

Add the input in `flake.nix`:

```nix
inputs.nur-rinruna.url = "github:Rinruna/nur-packages";
```

Pass `inputs` to your configuration modules, for example with
`specialArgs = { inherit inputs; };`.

### Import the module

In `configuration.nix`:

```nix
{ inputs, ... }:

{
  nixpkgs.overlays = [ inputs.nur-rinruna.overlays.default ];
  imports = [ inputs.nur-rinruna.nixosModules.modules ];

  services.honkCore = {
    enable = true;
    configFile = "/home/user/honk/config.dae";
  };
}
```

`configFile` is optional and defaults to `/etc/honk/config.dae`. Replace `user`
with your username; `~` is not expanded here. The path must be absolute, and the
file must already exist. The module does not create a configuration for you.

### Let the module apply the overlay

`nixosModules.default` imports `modules` and a module that applies
`overlays.default`:

```nix
{
  imports = [ inputs.nur-rinruna.nixosModules.default ];

  services.honkCore.enable = true;
}
```

Use this only if you do not manage `nixpkgs.overlays` yourself. Do not import
`nixosModules.modules` without applying the overlay: `pkgs.honk-core` would be
missing. `nixosModules.honk` is kept as a compatibility alias for `default`.

## Cachix

```nix
substituters = [
  "https://rinruna.cachix.org"
];
trusted-public-keys = [
  "rinruna.cachix.org-1:6hJ7u0tZlBZfspUXFRflUOgu2gGOYu+3MLD6fZodKaI="
];
```
