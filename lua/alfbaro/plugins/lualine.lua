return {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    event = "VeryLazy",
    init = function()
        -- Keep the statusline row empty until lualine draws it, so the layout does not jump.
        vim.g.lualine_laststatus = vim.o.laststatus
        if vim.fn.argc(-1) > 0 then
            vim.o.statusline = " "
        else
            vim.o.laststatus = 0
        end
    end,
    config = function()
        vim.o.laststatus = vim.g.lualine_laststatus
        local lualine = require("lualine")
        local time_utils = require("alfbaro.utils.time")
       lualine.setup({
            options = {
                theme = 'solarized_dark'
            },
            disabled_filetypes = { "packer", "snacks_picker_list" },
            sections = {
                lualine_a = { "mode" },
                lualine_b = { "branch", "diff" },
                lualine_c = { },
                lualine_x = { { "fileformat", symbols = { unix = "" } } },
                lualine_y = { "progress" },
                lualine_z = { "location", time_utils.lima_time , " " }
            }
        })
    end, 
}
