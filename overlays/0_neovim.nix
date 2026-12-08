self: super:
with super;
let
  config = ../config/nvim;
  # obsidian.nvim from unstable: native LSP completion and CJK tags arrived after
  # the stable pin. Falls back to self where `unstable` is not provided.
  obsidian-nvim = (self.unstable or self).vimPlugins.obsidian-nvim;
in
{
  # Plugins come from nixpkgs so flake.lock pins them; config/nvim is put on
  # the runtimepath so plugin/*.lua is sourced like a regular config dir.
  neovimWithConfig = wrapNeovim neovim-unwrapped {
    configure = {
      customLuaRC = ''
        vim.opt.runtimepath:prepend("${config}")
        vim.opt.runtimepath:append("${config}/after")
        dofile("${config}/init.lua")
      '';
      packages.aura.start = with vimPlugins; [
        (nvim-treesitter.withPlugins (p: with p; [
          bash
          beancount
          c
          cpp
          css
          csv
          dart
          elixir
          embedded_template
          go
          hcl
          heex
          html
          javascript
          jsdoc
          json
          markdown
          markdown_inline
          rbs
          ruby
          rust
          scss
          svelte
          terraform
          toml
          tsx
          typescript
          vue
          yaml
        ]))
        nvim-lspconfig
        obsidian-nvim
        mini-align
        mini-pairs
        mini-pick
        nvim-ts-autotag
        vim-table-mode
        vim-solarized8
        vim-airline
        vim-indent-guides
        vim-gitgutter
        nvim-treesitter-endwise # vim-endwise relies on regex syntax, off under tree-sitter
        vim-tmux-navigator
        vim-wakatime
      ];
    };
    # Only tools the editor alone needs; shared CLIs (ripgrep) live in auraCommon.
    extraMakeWrapperArgs = "--prefix PATH : ${lib.makeBinPath [ copilot-language-server ]}";
  };
}
