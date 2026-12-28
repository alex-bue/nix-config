{
  flake.modules.nixos.shell = { pkgs, ... }: {
    programs.zsh.enable = true;

    # Allow upstream Linux binaries installed by mise to find the ELF loader.
    programs.nix-ld.enable = true;
    environment.pathsToLink = [ "/share/nix-direnv" ];

    environment.systemPackages = with pkgs; [
      git
      curl
      chezmoi
      unzip
      stdenv.cc
      nix-direnv
    ];
  };
}
