# Decision 001 – Portable personal environment

Accepted direction. Migration is in progress.

A fresh Ubuntu or WSL account with Git and curl should be able to reproduce
the terminal environment without Nix. Rebuilding a managed machine should
work without a dotfiles checkout or an interactive user's PATH. Neither
repository activates the other. This keeps system recovery independent of
personal preferences.

## Decide who owns each resource

First identify the host, account and resource. Separate the executable,
configuration files, service registration and mutable state. Give each
resource one authoritative declaration and each file one writer per target.
Check both [dotfiles](https://github.com/alex-bue/dotfiles) and nix-config,
including host imports, templates and exclusions. A declaration alone
doesn't prove that a host uses it.

Apply the first matching rule to each part.

1. Credentials belong in a secret manager. Keep caches, databases, command
   history and other generated state local. Reference secrets at runtime.
2. Dependencies specific to a checkout belong in that project. Prefer its
   existing manifest and lockfile. Project runtime pins override personal
   defaults.
3. Machine capabilities belong in Nix on managed hosts. This includes OS
   settings, hardware, services, session startup, fonts, libraries and GUI
   installation. Use nix-darwin for declarative Homebrew casks and any
   required system formulae. Elsewhere the native OS supplies prerequisites.
4. Personal settings belong in chezmoi, including GUI preferences with
   stable config files. Use templates for platform differences. Leave
   app-written settings under app control when there is no safe file interface.
5. Personal commands and default runtimes belong in the global mise manifest
   deployed by chezmoi. Check platform and architecture support before
   selecting a backend.

| Example | How to split the work |
| --- | --- |
| Docker | Nix installs Desktop or runs the daemon. Use its bundled CLI where supplied. Keep credentials outside Git. |
| Ghostty, WezTerm | Nix installs apps and fonts. Chezmoi supplies terminal preferences. |
| Niri, AeroSpace | Nix installs the compositor or app and integrates the session. Chezmoi supplies personal keybindings and layout. |
| Git | The host supplies Git for bootstrap. Chezmoi renders identity and aliases. |
| Neovim, Herdr, Pi | Mise installs commands. Chezmoi owns personal configuration. |

## Exceptions and lifecycle

Record exceptions here with target, resource, reason and removal condition.
Prefer the smallest system dependency that makes the portable tool work.
Check command resolution in both a fresh login and a project shell.

- Git and curl must be available before first bootstrap. Chezmoi can install
  mise when missing. Neither tool should depend on its own manifest.
- On ab-mbp-m3, Nix supplies nh and just for maintenance before dotfiles
  exist. Mise also supplies just for portable use. Keep system recipes
  compatible with both until maintenance no longer requires a separate copy.

| Owner | Install and update | Remove and recover |
| --- | --- | --- |
| Nix | Change host composition, review lock updates separately, build before activation. | Remove declarations and check the build. Recover with a known good generation or revision. |
| Chezmoi | Follow the dotfiles README for bootstrap. Review rendered changes with `chezmoi diff` before applying. | Check for leftover targets. Preserve local edits and restore known good source before reapplying. |
| Mise | Edit the chezmoi manifest. Bootstrap runs `mise -C "$HOME" install`. Allow rolling utilities and pin compatibility-sensitive tools. | Remove the declaration, check other projects before pruning versions. Pin a working release to recover from a broken update. |

Temporary trials may stay local. Check activation cleanup before relying on
an undeclared package. Promote successful trials through the same rules.

## Retiring Home Manager

The [current activation map](home-manager.md) still applies. macOS uses the
portable split. WSL uses standalone Home Manager and the NixOS VM embeds it.
Existing Linux declarations are migration work. Freeze new ownership there.

1. Inventory active packages, file targets, symlinks and session dependencies.
   Compare rendered settings and preserve intentional host differences.
2. Test the dotfiles bootstrap twice in a disposable Ubuntu home. Verify
   shell startup, command paths and tool versions without Nix.
3. Migrate WSL first. Back up local edits, release old managed targets through
   the previous owner, then inspect the chezmoi diff before handing over.
   Stop on unexpected files. Keep the prior generation and source available
   for rollback, releasing new writers before restoring old ones.
4. Move VM session integration, including Niri and Noctalia startup, to NixOS.
   Verify ARM64 binaries, dynamic linking, login and desktop shortcuts in a
   disposable VM. Apply the same file handover to personal preferences.
5. After parity, remove obsolete Home Manager outputs, modules, inputs,
   recipes and docs. Review lock changes separately. Add checks for known
   collisions once the target mappings are stable.

Validate both repositories independently. A passing system build does not
verify the user's shell or desktop. Live activation requires explicit approval.
