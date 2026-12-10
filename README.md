# nur-packages

**Rinruna's personal [NUR](https://github.com/nix-community/NUR) repository**

[![Build](https://github.com/Rinruna/nur-packages/actions/workflows/build.yml/badge.svg?branch=main)](https://github.com/Rinruna/nur-packages/actions/workflows/build.yml)
[![Cachix Cache](https://img.shields.io/badge/cachix-rinruna-blue.svg)](https://rinruna.cachix.org)

## Packages

See https://nur.nix-community.org/repos/rinruna/

| Package | Description | x86_64-linux | aarch64-linux | aarch64-darwin |
| --- | --- | :---: | :---: | :---: |
| `blender-npr-port` | Blender fork with NPR rendering workflows | ✅ (DLSS) | ✅ | ✅ |
| `honk-core` | eBPF-based proxy with a Clash API | ✅ | ✅ | — |
| `jmcomic-qt` | Desktop client for JMComic | ✅ | — | — |
| `nexacl` | NexaCL Firefly Minecraft launcher (portable) | ✅ | — | — |
| `open-orpheus` | Orpheus browser host implementation | ✅ | ✅ | — |

DLSS is linked only on x86_64-linux (AMD64); the ARM builds disable DLSS and
Jolt's x86 SIMD flags. On x86_64-linux `blender-npr-port` links NVIDIA's
non-free DLSS SDK, so the flake package set enables unfree packages already;
when consuming the NUR overlay directly, set `nixpkgs.config.allowUnfree = true`.

Packages are built by CI on every platform listed in their `meta.platforms`,
so the aarch64-darwin CI leg currently builds Blender only.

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
