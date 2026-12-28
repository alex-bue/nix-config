{
  flake.modules.nixos.niri = { pkgs, ... }: {
    programs.niri.enable = true;

    # Commands used by the desktop shortcuts must work without a login shell.
    security.pam.services.swaylock = { };
    environment.systemPackages = with pkgs; [
      brightnessctl
      fuzzel
      orca
      playerctl
      swaylock
    ];
  };
}
