-- Language servers are not bundled; each is enabled only when found on PATH
-- (ruby-lsp comes from the project's Ruby, clangd from Xcode). Global JS
-- servers still load the project's own typescript / eslint.
local servers = {
  ruby_lsp = "ruby-lsp",
  clangd = "clangd",
  terraformls = "terraform-ls",
  ts_ls = "typescript-language-server",
  eslint = "vscode-eslint-language-server",
  svelte = "svelteserver",
  ruff = "ruff",
  gopls = "gopls",
  rust_analyzer = "rust-analyzer",
  expert = "expert",
  dartls = "dart",
}

-- Prettier (plugin/prettier.lua) formats JS/TS, as it did under ALE.
vim.lsp.config("ts_ls", {
  on_init = function(client)
    client.server_capabilities.documentFormattingProvider = false
  end,
})

-- Apply a source action (e.g. fix all) synchronously, so it lands before the write.
local function apply_source_action(client, bufnr, kind)
  local params = vim.lsp.util.make_range_params(0, client.offset_encoding)
  params.context = { only = { kind }, diagnostics = {} }
  local response = client:request_sync("textDocument/codeAction", params, 2000, bufnr)
  for _, action in ipairs(response and response.result or {}) do
    if not action.edit and client:supports_method("codeAction/resolve") then
      local resolved = client:request_sync("codeAction/resolve", action, 2000, bufnr)
      action = resolved and resolved.result or action
    end
    if action.edit then
      vim.lsp.util.apply_workspace_edit(action.edit, client.offset_encoding)
    end
  end
end

-- Fixes on save that ALE ran before formatting: eslint --fix and ruff --fix.
local fix_on_save = {
  eslint = function() vim.cmd.LspEslintFixAll() end,
  ruff = function(client, bufnr) apply_source_action(client, bufnr, "source.fixAll.ruff") end,
}

-- ruby-lsp can answer a semantic tokens request it already acknowledged as
-- cancelled, which Neovim reports as a red NO_RESULT_CALLBACK_FOUND error.
-- Its tokens only cover ambiguous syntax, so tree-sitter loses little.
vim.lsp.config("ruby_lsp", {
  init_options = { enabledFeatures = { semanticHighlighting = false } },
})

for name, cmd in pairs(servers) do
  if vim.fn.executable(cmd) == 1 then
    vim.lsp.enable(name)
  end
end

-- Follows the |lsp-attach| example in the Neovim docs.
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("aura-lsp", {}),
  callback = function(ev)
    local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
    if client.name == "copilot" then return end

    -- Complete while typing, as asyncomplete did: trigger on every printable key.
    if client:supports_method("textDocument/completion") then
      local chars = {}
      for i = 32, 126 do table.insert(chars, string.char(i)) end
      client.server_capabilities.completionProvider.triggerCharacters = chars
      vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
    end

    -- Fix, then format on save with the server's own formatter (e.g. rubocop
    -- via ruby-lsp). One group per client, so a second server on the buffer
    -- does not clear the first one's hook.
    local fix = fix_on_save[client.name]
    local format = client:supports_method("textDocument/formatting")
    if fix or format then
      vim.api.nvim_create_autocmd("BufWritePre", {
        buffer = ev.buf,
        group = vim.api.nvim_create_augroup("aura-lsp-save-" .. ev.buf .. "-" .. client.name, {}),
        callback = function()
          if fix then fix(client, ev.buf) end
          if format then vim.lsp.buf.format({ bufnr = ev.buf, id = client.id }) end
        end,
      })
    end
  end,
})

-- Same keys as the vim setup (asyncomplete): Tab/S-Tab move through the menu,
-- Enter confirms without a newline. Tab also accepts a Copilot suggestion.
vim.keymap.set("i", "<Tab>", function()
  if vim.fn.pumvisible() == 1 then return "<C-n>" end
  if vim.lsp.inline_completion.get() then return "" end
  return "<Tab>"
end, { expr = true })
vim.keymap.set("i", "<S-Tab>", function()
  return vim.fn.pumvisible() == 1 and "<C-p>" or "<S-Tab>"
end, { expr = true })
vim.keymap.set("i", "<CR>", function()
  return vim.fn.pumvisible() == 1 and "<C-y>" or "<CR>"
end, { expr = true })
