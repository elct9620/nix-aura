-- Auto-close brackets and quotes, replacing delimitMate. <CR> is left to the
-- completion mapping in lsp.lua, so Enter does not split a pair (as in delimitMate).
require("mini.pairs").setup()
