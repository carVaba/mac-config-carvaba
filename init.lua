vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- bin/tree-sitter builds parsers with the CLT linker; a global DEVELOPER_DIR would also send
-- xcrun (sourcekit-lsp) and xcodebuild to the CLT toolchain, which has no iOS SDK.
vim.env.PATH = vim.fn.stdpath("config") .. "/bin:" .. vim.env.PATH

-- Options load before plugins so 'background' is set once and the colorscheme loads once.
require("alfbaro.core")
require("alfbaro.lazy")

vim.api.nvim_set_option_value("clipboard", "unnamedplus", { scope = "global" })
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.opt.termguicolors = true
