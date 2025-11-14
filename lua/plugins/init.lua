return {
    {
        "neovim/nvim-lspconfig"
    },

    {
        -- LSP + Completion
        "hrsh7th/nvim-cmp",
        config = function()
            local cmp = require("cmp")
            cmp.setup({
              sources = {{ name = "nvim_lsp" }},
              mapping = cmp.mapping.preset.insert({
                ["<C-Space>"] = cmp.mapping.complete(),
                ["<CR>"] = cmp.mapping.confirm({ select = true }),
              }),
            })
            local capabilities = require("cmp_nvim_lsp").default_capabilities()
            vim.lsp.config.gopls = {
              cmd = { "gopls" },
              root_markers = { "go.work", "go.mod" },
              capabilities = capabilities,
              settings = {
                gopls = {
                  usePlaceholders = true,
                  completeUnimported = true,
                  staticcheck = true,
                  analyses = {
                    unusedparams = true,
                    shadow = true,
                  },
                },
              },
            }
            vim.lsp.enable({ "gopls" })
        end
    },

    {
        "hrsh7th/cmp-nvim-lsp"
    },

    {
        "github/copilot.vim"
    },

    {
        "nvim-telescope/telescope.nvim",
        config = function()
            require("telescope").setup({
                defaults = {
                hidden = true,
                no_ignore = true,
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
        -- ysiw
        "kylechui/nvim-surround",
        config = function()
            require("nvim-surround").setup()
        end
    },

    {
        -- Git blame
        "lewis6991/gitsigns.nvim",
        config = function()
            require("gitsigns").setup({
               current_line_blame = true,
               current_line_blame_opts = {
                   virt_text = true,
                   virt_text_pos = "eol",
                   delay = 1000,
               },
           })
       end
     },
     {
         "NeogitOrg/neogit",
         dependencies = {
            "nvim-lua/plenary.nvim",
            "sindrets/diffview.nvim",
            "nvim-telescope/telescope.nvim",
        },
         cmd = "Neogit",
         keys = {
             { "<leader>gg", "<cmd>Neogit<cr>", desc = "Show Neogit UI" },
         },
        config = function()
            require("neogit").setup()
        end
     },
   }

