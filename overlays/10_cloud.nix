self: super:
with super;
{
  auraCloud = buildEnv {
    name = "aura-cloud";
    paths = [
      awscli2
      ssm-session-manager-plugin
      # aws-sam-cli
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
      # Secrets & Tunnels
      vault
      cloudflared
    ];
 };
}
