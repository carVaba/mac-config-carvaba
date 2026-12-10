return {
    "mason-org/mason-lspconfig.nvim",
    -- vim.lsp.enable() also attaches to buffers that are already open, so this can wait for the UI.
    event = "VeryLazy",
    cmd = "Mason",
    opts = {
        ensure_installed = { "lua_ls", "pyright" },
    },
    dependencies = {
        { "mason-org/mason.nvim", opts = {
            ui = {
            icons = {
                package_installed = "✓",
                package_pending = "➜",
                package_uninstalled = "✗"
                }
             }
            }
        },
        "neovim/nvim-lspconfig",
    },
}