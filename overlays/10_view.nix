self: super:
with super;
{
  # Reading, searching and querying text and structured data
  auraView = buildEnv {
    name = "aura-view";
    paths = [
      glow
      leaf
      tailspin
      ripgrep
      fd
      silver-searcher-ng
      tree
      jq
      yq-go
    ];
  };
}
