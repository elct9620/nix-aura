self: super:
with super;
let
  unstable = self.unstable or self;
in
{
  # Exploring and querying tabular data
  auraData = buildEnv {
    name = "aura-data";
    paths = [
      visidataWithTheme
      unstable.duckdb # Use latest version
    ];
  };
}
