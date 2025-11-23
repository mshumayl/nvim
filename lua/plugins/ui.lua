return {
    {
        "sainnhe/gruvbox-material",
        lazy = false,
        priority = 1000,
        config = function()
            vim.g.gruvbox_material_background = "hard"
            vim.cmd.colorscheme("gruvbox-material")
            -- Inline diagnostics colors
            vim.api.nvim_set_hl(0, "DiagnosticError", { fg = "#ff0000", bg = "#1a0000", bold = true })
            vim.api.nvim_set_hl(0, "DiagnosticWarn", { fg = "#ffaa00", bg = "#331a00", bold = true })
            vim.api.nvim_set_hl(0, "DiagnosticInfo", { fg = "#00ffff", bg = "#001a1a", bold = true })
            vim.api.nvim_set_hl(0, "DiagnosticHint", { fg = "#888888", bg = "#0d0d0d", bold = true })
            vim.cmd("highlight link DiagnosticVirtualTextError DiagnosticError")
            vim.cmd("highlight link DiagnosticVirtualTextWarn DiagnosticWarn")
            vim.cmd("highlight link DiagnosticVirtualTextInfo DiagnosticInfo")
            vim.cmd("highlight link DiagnosticVirtualTextHint DiagnosticHint")
        end
    },
    {
        "nvim-treesitter/nvim-treesitter",
        config = function()
            require("nvim-treesitter.configs").setup({
                ensure_installed = { 
                    "go", "lua", "python", "javascript", "typescript", "html", "css", "json" 
                },
                highlight = {
                    enable = true,
                },
            })
        end
    },
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("lualine").setup({
                options = {
                    theme = "gruvbox-material",
                    section_separators = "",
                    component_separators = "",
                },
                sections = {
                    lualine_c = {
                        {
                            "filename",
                            path = 3,
                        }
                    }
                }
            })
        end
    }
}
