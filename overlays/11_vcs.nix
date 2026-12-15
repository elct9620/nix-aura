self: super:
with super;
{
  # Version control and the checks around a commit
  auraVcs = buildEnv {
    name = "aura-vcs";
    paths = [
      git
      git-lfs
      delta # The better diff tool can used by git
      cz-cli
      gitleaks # Secret scanner
    ];
  };
}
