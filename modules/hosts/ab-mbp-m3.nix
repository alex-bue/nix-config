{ config, inputs, ... }:
let
  inherit (config.flake.modules) darwin;
in
{
  flake.modules.darwin.ab-mbp-m3 = { pkgs, ... }: {
    imports = [
      darwin.alexander
      darwin.homebrew
      darwin.nix
      darwin.fonts
      darwin.darwin-defaults
      darwin.dbeaver
      darwin.docker-desktop
      darwin.vscode
      darwin.aerospace
      darwin.ghostty
      darwin.wezterm
      darwin.alfred
      darwin.anydesk
      darwin.anki
      darwin.betterdisplay
      darwin.bitwarden
      darwin.calibre
      darwin.chrome
      darwin.discord
      darwin.firefox
      darwin.iina
      darwin.karabiner-elements
      darwin.logi-options
      darwin.obsidian
      darwin.raycast
      darwin.scroll-reverser
      darwin.skim
      darwin.spotify
      darwin.steam
      darwin.subsurface
      darwin.syncthing
      darwin.zotero
    ];
    environment.systemPackages = with pkgs; [
      just
      nh
    ];
    networking.hostName = "ab-mbp-m3";
    nixpkgs.hostPlatform = "aarch64-darwin";
    system.stateVersion = 5;
  };

  flake.darwinConfigurations.ab-mbp-m3 = inputs.nix-darwin.lib.darwinSystem {
    modules = [ darwin.ab-mbp-m3 ];
  };
}
