-- xcode-select can point to an older Xcode whose ld rejects the newer CLT SDK (arm64e.x1),
-- which breaks tree-sitter parser builds. The CLT linker always matches its own SDK.
if vim.fn.isdirectory("/Library/Developer/CommandLineTools") == 1 then
  vim.env.DEVELOPER_DIR = "/Library/Developer/CommandLineTools"
end

require("alfbaro.lazy")
require("alfbaro.core")

vim.api.nvim_set_option_value("clipboard", "unnamedplus", { scope = "global" })
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.opt.termguicolors = true
