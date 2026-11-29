self: super:
with super;
{
  auraAssistant = buildEnv {
    name = "aura-assistant";
    paths = [
      agent-browser
      google-colab-cli
      # Headless llama-server for automation; Llama.app embeds its own server
      llama-cpp
      zhtw-mcp
    ];
 };
}
