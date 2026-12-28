{ ... }:
{
  flake.modules.darwin.ghostty = {
    homebrew.casks = [ "ghostty" ];
  };
  flake.modules.nixos.ghostty = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.ghostty ];
  };
}
