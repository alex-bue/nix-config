# Nix configuration

This flake manages the macOS host `ab-mbp-m3` and the experimental ARM64
NixOS host `nixos-vm`. WSL uses the standalone
[dotfiles bootstrap](https://github.com/alex-bue/dotfiles) without a Nix target.

## Architecture

Read the [ownership and migration guide](docs/environment-ownership.md)
before adding software or moving an existing installation. Nix manages the
machine and GUI installations. Chezmoi manages personal settings, including
desktop preferences. Mise supplies personal commands and runtimes.

Every Nix file under `modules/` is a flake-parts module discovered by
`import-tree`. Publish typed facets through `flake.modules.{darwin,nixos}`.
The hosts under `modules/hosts/` explicitly select which facets to activate.
For example, the WezTerm aspect installs a macOS cask or a NixOS package.
Its Lua configuration lives in dotfiles.

## Commands

The `justfile` remains the command-line entry point:

```sh
just
just build
just build nixos-vm
just switch
just check
just fmt
just update
just update-one nixpkgs
just upgrade
just gc
```

`build` never activates a configuration. `switch` and `upgrade` do activate
one and should only be run intentionally on the managed target.

## Adding configuration

1. Add or extend the owning concept under `modules/`.
2. Publish each implementation under its real module class.
3. Import facets from each concrete host that consumes them.
4. Keep non-Nix assets beside the owning aspect.
5. Run `just fmt`, `just check`, and build every affected output.

Do not add filesystem import registries, platform package dumps, feature-enable
flags, or global `specialArgs` merely to connect aspects.
