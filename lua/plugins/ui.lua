return {
    {
        "sainnhe/gruvbox-material",
        lazy = false,
        priority = 1000,
        config = function()
            vim.g.gruvbox_material_background = "hard"
            vim.cmd.colorscheme("gruvbox-material")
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
