# Nix configuration

Nix manages system settings, services, fonts and GUI apps. Each host in
[`modules/hosts`](modules/hosts) selects the modules it needs. macOS uses
nix-darwin and Homebrew. NixOS uses native system modules.

[Dotfiles](https://github.com/alex-bue/dotfiles) are installed separately.
Chezmoi manages personal settings and mise installs CLI tools. On WSL,
follow the dotfiles README directly.

## First install

**macOS (Apple Silicon)** — Install the Xcode Command Line Tools with
`xcode-select --install` and [Determinate Nix](https://determinate.systems/nix/).
Open a new terminal. The Mac configuration assumes the account `ab`.

**NixOS (ARM64 VM)** — [Install NixOS](https://nixos.org/download/#nixos-iso)
with the user `alex`. Nix is included. Run `nix-shell -p git` if Git is missing.

Clone the repository on the target machine.

```sh
git clone https://github.com/alex-bue/nix-config.git
cd nix-config
```

On macOS, bootstrap nix-darwin.

```sh
sudo nix run github:nix-darwin/nix-darwin/master#darwin-rebuild -- switch --flake .#ab-mbp-m3
```

On NixOS, first match the disk UUIDs and boot settings in
[the VM hardware module](modules/hardware/nixos-vm.nix) to the installed
system. Compare with `/etc/nixos/hardware-configuration.nix`.

```sh
sudo env NIX_CONFIG='experimental-features = nix-command flakes' nixos-rebuild switch --flake .#nixos-vm
```

## Deploy changes

After the first install, open a new shell in the repository. Use the local
host name in place of `ab-mbp-m3` on the VM (`nixos-vm`).

```sh
just check
just build ab-mbp-m3    # Build without activating
just switch ab-mbp-m3   # Apply to this machine
```

Run `just` to list recipes. Use `just update` to refresh flake inputs before
checking and deploying an upgrade.
