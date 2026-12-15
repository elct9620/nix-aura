self: super:
with super;
{
  # Building, packaging and inspecting artifacts
  auraBuild = buildEnv {
    name = "aura-build";
    paths = [
      cmake
      pkg-config
      protobuf
      upx
      dive # Container image layers
    ];
  };
}
