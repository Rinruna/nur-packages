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

`nixosModules.honk` installs `honk-core` and runs it as the `honk-core` systemd service:

```nix
{
  imports = [ inputs.nur-rinruna.nixosModules.honk ];

  services.honkCore.enable = true;
}
```

`configFile` defaults to `/etc/honk/config.dae`; the service runs as root, so use an absolute path.

## Cachix

```nix
substituters = [
  "https://rinruna.cachix.org"
];
trusted-public-keys = [
  "rinruna.cachix.org-1:6hJ7u0tZlBZfspUXFRflUOgu2gGOYu+3MLD6fZodKaI="
];
```
