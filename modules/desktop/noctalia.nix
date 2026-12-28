{ inputs, ... }:
{
  flake.modules.nixos.noctalia = { pkgs, ... }: {
    # Niri starts the shell directly. The pinned release deprecates its systemd unit.
    environment.systemPackages = [
      inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };
}
