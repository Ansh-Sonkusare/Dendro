{self, ...}: {
  flake.homeModules.packages = {pkgs, ...}: let
    claude-code = self.packages.${pkgs.system}.claude-code;
  in {
    home.packages = with pkgs; [
      gnumake
      wget
      coreutils
      python3
      uv
      git
      claude-code
      codex
      openssl
      jq
      gcc
      gh
      # ponytail: nixpkgs opencode node_modules hash is stale; the output differs per platform. drop when nixpkgs fixes it
      (opencode.overrideAttrs (prev: {
        node_modules = prev.node_modules.overrideAttrs {
          outputHash =
            if pkgs.stdenv.hostPlatform.isDarwin
            then "sha256-dIveiaiPFGSItwLyeMuPDxTE9gpvvnlTCB/+nG24qCc="
            else "sha256-prx9dX7kUvs/E3zopkaPk5LXh3xJAy5sZeum/W8L7cA=";
        };
      }))
      lua
      alejandra
      nil
      unrar
      fzf
      bat
      ripgrep
      fira-code
      fira-code-symbols
      nushell
      starship
    ];
  };
}
