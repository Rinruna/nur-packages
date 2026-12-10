# nur-packages

**Rinruna's personal [NUR](https://github.com/nix-community/NUR) repository**

[![Build](https://github.com/Rinruna/nur-packages/actions/workflows/build.yml/badge.svg?branch=main)](https://github.com/Rinruna/nur-packages/actions/workflows/build.yml)
[![Cachix Cache](https://img.shields.io/badge/cachix-rinruna-blue.svg)](https://rinruna.cachix.org)

## Packages

See https://nur.nix-community.org/repos/rinruna/

| Package | x86_64-linux | aarch64-linux | aarch64-darwin |
| --- | :---: | :---: | :---: |
| `blender-npr-port` | ✅ (DLSS) | ✅ | ✅ |
| `honk-core` | ✅ | ✅ | — |
| `jmcomic-qt` | ✅ | — | — |
| `nexacl` | ✅ | — | — |
| `open-orpheus` | ✅ | ✅ | — |

## NixOS module

`nixosModules.honk` installs `honk-core` and runs it as the `honk` systemd service.
Through NUR it is also available as `nur.repos.rinruna.modules.nixos.honk`.

Add the flake input:

```nix
{
  inputs.nur-rinruna = {
    url = "github:Rinruna/nur-packages";
    inputs.nixpkgs.follows = "nixpkgs";
  };
}
```

Import the module and enable the service. This assumes `inputs` is passed to your modules, e.g. via `specialArgs = { inherit inputs; };`:

```nix
{ inputs, ... }:

{
  imports = [ inputs.nur-rinruna.nixosModules.honk ];

  services.honkCore = {
    enable = true;
    configFile = "/etc/honk/config.dae";
  };
}
```

`configFile` defaults to `/etc/honk/config.dae`. The service runs as root, so use an absolute path; for a config in your home directory, set it to e.g. `/home/your-user/.config/honk/config.dae`.

## Cachix

```nix
substituters = [
  "https://rinruna.cachix.org"
];
trusted-public-keys = [
  "rinruna.cachix.org-1:6hJ7u0tZlBZfspUXFRflUOgu2gGOYu+3MLD6fZodKaI="
];
```
