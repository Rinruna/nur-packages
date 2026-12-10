# nur-packages

**Rinruna's personal [NUR](https://github.com/nix-community/NUR) repository**

[![Build](https://github.com/Rinruna/nur-packages/actions/workflows/build.yml/badge.svg?branch=main)](https://github.com/Rinruna/nur-packages/actions/workflows/build.yml)
[![Cachix Cache](https://img.shields.io/badge/cachix-rinruna-blue.svg)](https://rinruna.cachix.org)

## Packages

See https://nur.nix-community.org/repos/rinruna/

| Package | x86_64-linux | aarch64-linux | aarch64-darwin |
| --- | :---: | :---: | :---: |
| `blender-npr-port` | ✅ (DLSS) | ✅ | ✅ |
| `doona-web` | ✅ | ✅ | — |
| `honk-core` | ✅ | ✅ | — |
| `jmcomic-qt` | ✅ | — | — |
| `nexacl` | ✅ | — | — |
| `open-orpheus` | ✅ | ✅ | — |

## NixOS module

`nixosModules.modules` installs the `honk-core` service without touching `nixpkgs.overlays`, so apply the overlay to your own `pkgs`:

```nix
{
  inputs.nur-rinruna.url = "github:Rinruna/nur-packages";

  nixpkgs.overlays = [ inputs.nur-rinruna.overlays.default ];
  imports = [ inputs.nur-rinruna.nixosModules.modules ];

  services.honkCore = {
    enable = true;
    configFile = "/home/your-user/.config/honk/config.dae";
  };
}
```

`nixosModules.default` combines the module and the overlay, for consumers that do not manage `pkgs` themselves. `configFile` defaults to `/etc/honk/config.dae`; the service runs as root, so use an absolute path. Omit `configFile` to use the default.

## Cachix

```nix
substituters = [
  "https://rinruna.cachix.org"
];
trusted-public-keys = [
  "rinruna.cachix.org-1:6hJ7u0tZlBZfspUXFRflUOgu2gGOYu+3MLD6fZodKaI="
];
```
