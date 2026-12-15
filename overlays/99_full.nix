self: super:
with super;
{
  auraFull = buildEnv {
    name = "aura-full";
    paths = [
      auraCommon
      auraEditor
      auraView
      auraData
      auraSystem
      auraMedia
      auraWriting
      auraVcs
      auraForge
      auraBuild
      auraQuality
      auraDomain
      auraCloud
      auraMl
      auraAgent
      auraAgentTools
      auraRuby
      auraPython
      auraGo
      auraNode
      auraRust
      auraJava
      auraGodot
      auraFormal
    ];
  };

  # Presets name a purpose, not a machine; a machine that needs more adds
  # blocks next to a preset instead of getting a preset of its own.
  auraLite = buildEnv {
    name = "aura-lite";
    paths = [
      auraCommon
      auraEditor
      auraView
      auraSystem
      auraWriting
      auraVcs
      auraForge
      auraBuild
      auraQuality
      auraRuby
      auraNode
    ];
  };
}
