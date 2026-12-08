-- Format with Prettier on save, as ALE did. Prettier has no language server,
-- so it runs on the buffer text; the project's own prettier wins over PATH.
-- The buffer is only replaced when prettier exits cleanly with output, so a
-- syntax error or a missing prettier leaves the text untouched.
local filetypes = {
  css = true,
  javascript = true,
  javascriptreact = true,
  json = true,
  typescript = true,
  typescriptreact = true,
}

local function find_prettier(dir)
  for parent in vim.fs.parents(dir .. "/.") do
    local bin = vim.fs.joinpath(parent, "node_modules/.bin/prettier")
    if vim.fn.executable(bin) == 1 then return bin end
  end
  if vim.fn.executable("prettier") == 1 then return "prettier" end
end

vim.api.nvim_create_autocmd("BufWritePre", {
  group = vim.api.nvim_create_augroup("aura-prettier", {}),
  callback = function(ev)
    if not filetypes[vim.bo[ev.buf].filetype] then return end
    local path = vim.fn.fnamemodify(ev.match, ":p")
    local dir = vim.fs.dirname(path)
    local prettier = find_prettier(dir)
    if not prettier then return end

    local lines = vim.api.nvim_buf_get_lines(ev.buf, 0, -1, false)
    local result = vim.system({ prettier, "--stdin-filepath", path }, {
      cwd = dir,
      stdin = table.concat(lines, "\n") .. "\n",
      text = true,
    }):wait(5000)

    if result.code ~= 0 or result.stdout == "" then
      vim.notify("prettier: " .. vim.trim(result.stderr or "failed"), vim.log.levels.WARN)
      return
    end

    local formatted = vim.split(result.stdout:gsub("\n$", ""), "\n", { plain = true })
    if vim.deep_equal(formatted, lines) then return end
    local view = vim.fn.winsaveview()
    vim.api.nvim_buf_set_lines(ev.buf, 0, -1, false, formatted)
    vim.fn.winrestview(view)
  end,
})
