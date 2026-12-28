# Decision 001 – Portable personal environment

Accepted. Existing installations require the manual handover below.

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
- On both managed hosts, Nix supplies nh and just for maintenance before dotfiles
  exist. Mise also supplies just for portable use. Keep system recipes
  compatible with both until maintenance no longer requires a separate copy.
- On the VM, Nix supplies chezmoi, unzip and a compiler for bootstrap and
  editor builds, nix-ld for upstream Linux binaries, nix-direnv for Nix
  environments and wl-clipboard for Wayland. Revisit these when the
  respective platform requirements disappear.

| Owner | Install and update | Remove and recover |
| --- | --- | --- |
| Nix | Change host composition, review lock updates separately, build before activation. | Remove declarations and check the build. Recover with a known good generation or revision. |
| Chezmoi | Follow the dotfiles README for bootstrap. Review rendered changes with `chezmoi diff` before applying. | Check for leftover targets. Preserve local edits and restore known good source before reapplying. |
| Mise | Edit the chezmoi manifest. Bootstrap runs `mise -C "$HOME" install`. Allow rolling utilities and pin compatibility-sensitive tools. | Remove the declaration, check other projects before pruning versions. Pin a working release to recover from a broken update. |

Temporary trials may stay local. Check activation cleanup before relying on
an undeclared package. Promote successful trials through the same rules.

## Handover from Home Manager

For a fresh WSL installation use Ubuntu and follow the dotfiles README.
For a fresh VM build the host first, then initialize dotfiles as alex.
Use the matching dotfiles revision with Niri and Noctalia support before
relying on a graphical login. Keep a working terminal or TTY available.

For an existing installation, schedule this separately from building the
flake. Removing declarations from Git leaves existing home files in place.

1. Save the previous system or standalone generation and both repository
   revisions. Back up personal files and inventory managed links, user
   services and shell startup files. Keep the old checkout available.
2. Stage the new dotfiles without applying. Compare rendered settings with
   existing ones using `chezmoi diff`. Preserve local edits and Git identity.
   The portable shell defaults replace the old Zsh plugins. Tmux is disabled
   by default. Statix is no longer globally installed.
3. On WSL, retire the standalone installation using the previous Home Manager
   installation after reviewing its uninstall operation. On the VM, activate
   the validated replacement system only during the approved migration.
   Check for stale user units, profiles and links into old generations.
   Move aside only confirmed obsolete targets. Stop on unknown ownership.
4. Review the diff again, apply dotfiles as the user, and open a fresh shell.
   Verify Git identity, editor, mise tool paths and direnv. On the VM verify
   Niri, Noctalia, terminal shortcuts and clipboard. Check a second diff.
   Use `just gc` deliberately on managed hosts. The old user cleanup timer
   and implicit nh flake path are no longer configured.
5. For rollback, stop new writers, restore saved files and reactivate the
   previous generation with its original checkout before resuming changes.
   Keep the old generation until the replacement passes login checks.
