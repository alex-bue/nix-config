{ ... }:
{
  flake.modules.darwin.wezterm = {
    homebrew.casks = [ "wezterm" ];
  };
  flake.modules.nixos.wezterm = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.wezterm ];
  };
}
