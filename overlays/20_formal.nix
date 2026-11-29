self: super:
with super;
{
  # Formal specification and verification toolchains, not tied to one
  # language, so TLA+ siblings such as Quint or TLAPS can join later.
  auraFormal = buildEnv {
    name = "aura-formal";
    paths = [
      # The 1.7 stable line rather than tlaplus18: nixpkgs' 1.8.0 is a 2023
      # snapshot of upstream's rolling pre-release, whose jar URL has since
      # been overwritten, so it is older in practice and cannot be rebuilt.
      tlaplus # tlc, tlasany, pcal, tlatex
      tlafmt
    ];
  };
}
