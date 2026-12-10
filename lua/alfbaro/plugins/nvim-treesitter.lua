return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  -- main has no release tags; the only tags (v0.10.0) are on the old master branch for Nvim 0.11.
  version = false,
  -- Upstream does not support lazy-loading: queries must be on runtimepath before the first FileType.
  lazy = false,
  build = ":TSUpdate",
  init = function()
    local has_cli = vim.fn.executable("tree-sitter") == 1
    local highlight = function(bufnr, lang)
      if not vim.treesitter.language.add(lang) then
        return vim.notify(
          string.format("Treesitter cannot load parser for language: %s", lang),
          vim.log.levels.INFO,
          { title = "Treesitter" }
        )
      end
      vim.treesitter.start(bufnr)
    end

    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        local ft = vim.bo.filetype
        local bt = vim.bo.buftype
        local buf = args.buf

        if bt ~= "" then
          return
        end

        local ok, treesitter = pcall(require, "nvim-treesitter")
        if not ok then
          return
        end

        -- foldexpr is set globally in core/options.lua; React files fold better by indent.
        if ft == "javascriptreact" or ft == "typescriptreact" then
          vim.opt_local.foldmethod = "indent"
        else
          vim.opt_local.foldmethod = "expr"
        end

        vim.schedule(function()
          if vim.fn.mode() ~= "t" then
            vim.cmd("silent! normal! zx")
          end
        end)

        if not vim.tbl_contains({ "python", "html", "yaml", "markdown" }, ft) then
          vim.bo.indentexpr = "v:lua.require('nvim-treesitter').indentexpr()"
        end

        if not has_cli then
          vim.api.nvim_echo({
            { "tree-sitter CLI not found. Parsers cannot be installed.", "ErrorMsg" },
          }, true, {})
          return false
        end

        if not vim.treesitter.language.get_lang(ft) then
          return
        end

        if vim.list_contains(treesitter.get_installed(), ft) then
          highlight(buf, ft)
        elseif vim.list_contains(treesitter.get_available(), ft) then
          treesitter.install(ft):await(function()
            highlight(buf, ft)
          end)
        end
      end,
    })
  end,
  config = function(_, opts)
    local treesitter = require("nvim-treesitter")
    treesitter.setup()
    if vim.fn.executable("tree-sitter") ~= 1 then
      vim.api.nvim_echo({
        { "tree-sitter CLI not found. Parsers cannot be installed.", "ErrorMsg" },
      }, true, {})
      return false
    end
    treesitter.install(opts.install)
  end,
  opts = {
    install = {
      "bash",
      "c",
      "diff",
      "json",
      "lua",
      "luadoc",
      "luap",
      "markdown",
      "markdown_inline",
      "printf",
      "python",
      "regex",
      "vim",
      "vimdoc",
      "xml",
      "yaml",
      "swift",
    },
  },
}
