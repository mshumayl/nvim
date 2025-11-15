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
}
