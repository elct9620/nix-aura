self: super:
with super;
{
  # Editors, each carrying the repo's own configuration
  auraEditor = buildEnv {
    name = "aura-editor";
    paths = [
      vimWithConfig
      neovimWithConfig
    ];
  };
}
