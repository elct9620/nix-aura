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

  # The shell environment every machine starts from
  auraCommon = buildEnv {
    name = "aura-common";
    paths = [
      self.auraConfig
      # `cat` is bat; kept beside coreutils so its lower priority settles the clash
      batWithAlias
      tmuxWithConfig
      powerline-go
      zsh-autosuggestions
      zsh-completions
      direnv
      nix-direnv
    ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
      # GNU userland, which Linux already ships
      coreutils
      reattach-to-user-namespace
    ];
  };
}
