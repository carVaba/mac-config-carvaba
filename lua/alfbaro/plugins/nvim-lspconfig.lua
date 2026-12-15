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

    -- Without settings, sourcekit-lsp builds a package for macOS, so an iOS-only package
    -- (no buildServer.json, no .macOS platform) gets no index. Build it for the iOS Simulator instead.
    local sim_sdk
    local function ios_package_options(root)
      if not root or vim.uv.fs_stat(root .. "/buildServer.json") then return nil end
      local ok, lines = pcall(vim.fn.readfile, root .. "/Package.swift")
      if not ok or #lines == 0 then return nil end
      local manifest = table.concat(lines, "\n")
      if not manifest:find("%.iOS%s*%(") or manifest:find("%.macOS%s*%(") then return nil end

      if not sim_sdk then
        local result = vim.system({ "xcrun", "--sdk", "iphonesimulator", "--show-sdk-path" }, { text = true }):wait()
        if result.code ~= 0 then return nil end
        sim_sdk = vim.trim(result.stdout)
      end

      local major, minor = manifest:match("%.iOS%s*%(%s*%.v(%d+)_?(%d*)")
      if not major then major, minor = manifest:match('%.iOS%s*%(%s*"(%d+)%.?(%d*)') end
      local version = (major or "16") .. "." .. ((minor and minor ~= "") and minor or "0")
      local arch = vim.uv.os_uname().machine == "arm64" and "arm64" or "x86_64"
      return {
        swiftPM = {
          triple = arch .. "-apple-ios" .. version .. "-simulator",
          swiftCompilerFlags = { "-sdk", sim_sdk },
          cCompilerFlags = { "-isysroot", sim_sdk },
        },
      }
    end

    -- Enable sourcekit-lsp only when a Swift file opens.
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "swift",
      once = true,
      callback = function()
        vim.lsp.config("sourcekit", {
          root_dir = function(bufnr, on_dir)
            on_dir(vim.fs.root(bufnr, { "Package.swift", ".git" }))
          end,
          cmd = { "xcrun", "sourcekit-lsp" },
          before_init = function(params, config)
            local options = ios_package_options(config.root_dir)
            if options then
              params.initializationOptions = vim.tbl_deep_extend("force", params.initializationOptions or {}, options)
            end
          end,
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
