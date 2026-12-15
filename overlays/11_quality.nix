self: super:
with super;
{
  # Linting, testing and test reports
  auraQuality = buildEnv {
    name = "aura-quality";
    paths = [
      shellcheck
      bats
      allure
      sumitsubo # Spec-versus-code linter
    ];
  };
}
