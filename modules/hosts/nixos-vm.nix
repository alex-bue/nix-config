{ config, inputs, ... }:
let
  inherit (config.flake.modules) nixos;
in
{
  flake.modules.nixos.nixos-vm = {
    imports = [
      nixos.nixos-vm-hardware
      nixos.alexander
      nixos.nix
      nixos.fonts
      nixos.shell
      nixos.openssh
      nixos.dbus
      nixos.greetd
      nixos.keyring
      nixos.networkmanager
      nixos.niri
      nixos.noctalia
      nixos.pipewire
      nixos.polkit
      nixos.portal
      nixos.session
      nixos.firefox
      nixos.ghostty
      nixos.wezterm
    ];
    # System fallback for first login. A personal Niri config takes precedence.
    environment.etc."niri/config.kdl".text = ''
      spawn-at-startup "noctalia-shell"
      binds {
          Mod+Return { spawn "wezterm"; }
          Mod+Space { spawn "fuzzel"; }
          Mod+Shift+E { quit; }
      }
    '';
    system.stateVersion = "24.11";
    time.timeZone = "Europe/Copenhagen";
    virtualisation.vmware.guest.enable = true;
    networking.hostName = "nixos-vm";
    nixpkgs.hostPlatform = "aarch64-linux";
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;
  };

  flake.nixosConfigurations.nixos-vm = inputs.nixpkgs.lib.nixosSystem {
    modules = [ nixos.nixos-vm ];
  };
}
