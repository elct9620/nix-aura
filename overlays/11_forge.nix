self: super:
with super;
{
  # Clients for code forges and issue trackers
  auraForge = buildEnv {
    name = "aura-forge";
    paths = [
      gh
      glab
      jira-cli-go
    ];
  };
}
