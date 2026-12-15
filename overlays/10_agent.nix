self: super:
with super;
let
  unstable = self.unstable or self;
in
{
  # AI agents operated directly; the tools they call live in auraAgentTools.
  auraAgent = buildEnv {
    name = "aura-agent";
    paths = [
      unstable.pi-coding-agent # Only in unstable
    ];
  };
}
