return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    { "hrsh7th/cmp-nvim-lsp" },
  },
  config = function()
    vim.lsp.config("*", {
      capabilities = require("cmp_nvim_lsp").default_capabilities(),
    })

    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("alfbaro-lsp-attach", { clear = true }),
      callback = function(args)
        local opts = { buffer = args.buf, silent = true }

        opts.desc = "Show line diagnostics"
        vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)

        opts.desc = "Show LSP definition"
        vim.keymap.set("n", "gd", function() Snacks.picker.lsp_definitions() end, opts)
      end,
    })

    -- Look up sourcekit-lsp and enable it only when a Swift file opens.
    -- This avoids a blocking `xcrun` call on every Neovim startup.
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "swift",
      once = true,
      callback = function()
        vim.lsp.config("sourcekit", {
          root_dir = function(bufnr, on_dir)
            on_dir(vim.fs.root(bufnr, { "Package.swift", ".git" }))
          end,
          cmd = { vim.trim(vim.fn.system("xcrun -f sourcekit-lsp")) },
        })
        vim.lsp.enable("sourcekit")
      end,
    })

    local signs = { Error = " ", Warn = " ", Hint = "󰠠 ", Info = " " }

    vim.diagnostic.config({
      float = { border = "rounded" },
      virtual_text = true,
      signs = {
        text = {
          [vim.diagnostic.severity.ERROR] = signs.Error,
          [vim.diagnostic.severity.WARN] = signs.Warn,
          [vim.diagnostic.severity.HINT] = signs.Hint,
          [vim.diagnostic.severity.INFO] = signs.Info,
        },
        linehl = {
          [vim.diagnostic.severity.ERROR] = "ErrorMsg",
        },
        numhl = {
          [vim.diagnostic.severity.WARN] = "WarningMsg",
        },
      },
    })
  end,
}
