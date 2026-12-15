self: super:
with super;
let
  unstable = self.unstable or self;
in
{
  auraCloud = buildEnv {
    name = "aura-cloud";
    paths = [
      awscli2
      ssm-session-manager-plugin
      unstable.aws-sam-cli # Usually broken in stable nixpkgs
      okta-aws-cli
      # Configuration Management
      ansible
      ansible-lint
      # Kubernetes
      kubectl
      kustomize
      kubernetes-helm
      kubeseal
      kn
      func
      # Infrastructure as Code, kept current with providers
      unstable.terraform
      unstable.terragrunt
      # Secrets & Tunnels
      vault
      cloudflared
    ];
 };
}
