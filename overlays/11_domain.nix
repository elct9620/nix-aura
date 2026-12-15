self: super:
with super;
{
  # Tools for one specific domain: devices, sites, images
  auraDomain = buildEnv {
    name = "aura-domain";
    paths = [
      android-tools # adb/fastboot for Android device debugging
      hugo
      imagemagick
    ];
  };
}
