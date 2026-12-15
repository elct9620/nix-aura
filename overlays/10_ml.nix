self: super:
with super;
let
  unstable = self.unstable or self;
in
{
  # Machine learning platforms and datasets
  auraMl = buildEnv {
    name = "aura-ml";
    paths = [
      unstable.kaggle # Kaggle CLI 2.x only in unstable
    ];
  };
}
