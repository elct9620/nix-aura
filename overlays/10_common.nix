self: super:
with super;
{
  auraConfig = stdenv.mkDerivation {
    name = "aura-config";
    src = ../etc;
    installPhase = ''
      mkdir -p $out/etc
      cp -r . $out/etc
    '';
  };

  auraCommon = buildEnv {
    name = "aura-common";
    paths = [
      self.auraConfig
      # Text
      glow
      leaf
      batWithAlias
      silver-searcher-ng
      fd
      ripgrep
      vale # Writing linter
      # Editor
      vimWithConfig
      neovimWithConfig
      # Shell
      tmuxWithConfig
      powerline-go
      zsh-autosuggestions
      zsh-completions
      # Tools
      wget
      jq
      yq-go
      visidataWithTheme # Tabular data explorer
      cloc
      tailspin
      mtr
      rclone
      poppler-utils
      defuddle
      # System
      htop
      tree
      # Utils
      inetutils
      ffmpeg
      # Nix
      direnv
      nix-direnv
    ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
      # GNU userland, which Linux already ships
      coreutils
      reattach-to-user-namespace
    ];
 };
}
