self: super:
with super;
{
  vim-full = vim-full.override {
    guiSupport = false;
    darwinSupport = stdenv.hostPlatform.isDarwin;
  };

  # Not installed by any block: kept as the fallback until neovimWithConfig has
  # proven itself in daily use, then this file and config/vimrc go together.
  vimWithConfig = buildEnv {
    name = "vimWithConfig";
    paths = [
      (self.vim-full.customize {
        vimrcConfig.customRC = builtins.readFile ../config/vimrc;
      })
    ];
  };
}
