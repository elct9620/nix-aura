self: super:
with super;
{
  # Inspecting the host and the network
  auraSystem = buildEnv {
    name = "aura-system";
    paths = [
      htop
      mtr
      inetutils
      wget
    ];
  };
}
