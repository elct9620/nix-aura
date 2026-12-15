self: super:
with super;
let
  unstable = self.unstable or self;
in
{
  # Capabilities an AI agent calls while it works, not agents themselves.
  # Taken from unstable: these tools follow the agents' fast release pace.
  auraAgentTools = buildEnv {
    name = "aura-agent-tools";
    paths = with unstable; [
      agent-browser
      google-colab-cli
      # Headless llama-server for automation; Llama.app embeds its own server
      llama-cpp
      zhtw-mcp
    ];
  };
}
