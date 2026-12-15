self: super:
with super;
{
  # Checking prose and measuring code
  auraWriting = buildEnv {
    name = "aura-writing";
    paths = [
      vale # Writing linter
      cloc
    ];
  };
}
