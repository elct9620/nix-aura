self: super:
with super;
{
  # Interactive exploration of tabular data
  auraData = buildEnv {
    name = "aura-data";
    paths = [
      visidataWithTheme
    ];
  };
}
