self: super:
with super;
{
  # Converting documents and media, and moving files to storage
  auraMedia = buildEnv {
    name = "aura-media";
    paths = [
      ffmpeg
      poppler-utils
      defuddle # Web page to Markdown
      rclone
    ];
  };
}
