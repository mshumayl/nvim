return {
    {
        "nvim-telescope/telescope.nvim",
        config = function()
            require("telescope").setup({
                defaults = {
                    hidden = true,
                    layout_strategy = "vertical",
                    layout_config = {
                        vertical = {
                        prompt_position = "bottom",
                            width = { padding = 0 },
                            height = { padding = 0 },
                            preview_height = 0.6,
                        },
                    },
                    sorting_strategy = "ascending",
                },
                pickers = {
                    find_files = {
                        hidden = true,
                        find_command = { "rg", "--files", "--hidden", "--no-ignore", "-g", "!.git" },
                    },
                },
            })
        end
    },
    {
        -- Braces, parentheses, etc.
        "windwp/nvim-autopairs",
        config = function()
            require("nvim-autopairs").setup()
        end
    },
    {
        -- ysiw
        "kylechui/nvim-surround",
        config = function()
            require("nvim-surround").setup()
        end
    },
}
