return {
    {
        "neovim/nvim-lspconfig",
        dependencies = { "seblj/roslyn.nvim" },
        config = function()
            local capabilities = require("cmp_nvim_lsp").default_capabilities()

            -- Go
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

            -- Racket
            vim.lsp.config.racket_langserver = {
              cmd = { "racket", "--lib", "racket-langserver" },
              capabilities = capabilities,
            }
            vim.lsp.enable({ "racket_langserver" })
            
            -- C# (Roslyn)
            vim.lsp.config.roslyn = {
                cmd = {
                    "dotnet",
                    vim.fn.expand("~/.local/share/nvim/roslyn/content/LanguageServer/osx-arm64/Microsoft.CodeAnalysis.LanguageServer.dll"),
                    "--logLevel=Information",
                    "--extensionLogDirectory=" .. vim.fn.stdpath("state"),
                    "--stdio",
                },
                root_markers = { "*.sln", "*.csproj" },
                capabilities = capabilities,
            }
            require("roslyn").setup()

            -- C (llvm)
            vim.lsp.config.clangd = {
              cmd = { "clangd", "--background-index" },
              root_markers = { "compile_commands.json", ".clangd", ".CMakeLists.txt" },
              capabilities = capabilities,
            }
            vim.lsp.enable({ "clangd" })
        end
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
        end
    },
    {
        "hrsh7th/cmp-nvim-lsp"
    },
}
