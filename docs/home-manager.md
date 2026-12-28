# Home Manager activation

For migration and new work, see [environment ownership](environment-ownership.md).

Each user and target has one activation owner:

| Target | Activation owner | Home Manager composition |
| --- | --- | --- |
| `alex@nixos-vm` | `nixos-rebuild` | `gui` environment on Linux |
| `ab@personal-wsl` | standalone Home Manager | `base` environment |

The NixOS profile is embedded in its system configuration. Build or activate
it through the NixOS system output. The WSL target runs Ubuntu and uses
standalone Home Manager:

```sh
just build 'ab@personal-wsl'
just switch 'ab@personal-wsl'
```

The WSL target assumes user `ab`, home `/home/ab`, and `x86_64-linux`.

Home Manager facets are published under `modules.homeManager`. Application
facets own their settings and managed files. The `base` composition provides
the shared terminal setup, while `gui` extends it with cross-platform graphical
applications. Hosts add platform desktop facets directly. Embedded environments
use the parent system's nixpkgs instance,
while the standalone environment constructs an unfree-enabled nixpkgs instance.

## macOS

On `ab-mbp-m3`, nix-darwin owns system settings, fonts, and Homebrew casks.
It also provides `nh` and `just` for system maintenance. Chezmoi owns the
shell and app dotfiles. It applies Ghostty and WezTerm configs everywhere and
the AeroSpace config on macOS. Mise installs the user CLI tools from the
chezmoi manifest. The Karabiner JSON is kept here for reference and edited
through Karabiner.

The `pre-chezmoi-darwin` tag records the earlier Home Manager setup.

## On-demand tools

Persistent terminal, editor, and repository facets come from the `base`
environment. Language toolchains, container clients, document processors, and
media utilities should normally come from project development shells or
temporary `nix shell` invocations.
