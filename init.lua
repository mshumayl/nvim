-- Disable Copilot for certain filetypes
vim.g.copilot_filetypes = {
    markdown = false,
    racket = false,
    scheme = false,
}

require("config.lazy")

-- Settings
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.smartindent = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.clipboard = "unnamedplus"
vim.opt.scrolloff = 9999
vim.opt.autoread = true

-- Inline LSP diagnostics
vim.diagnostic.config({
  virtual_text = {
    spacing = 4,
    prefix = "■",
    format = function(diag)
      return string.format("%s", diag.message)
    end,
  },
  signs = true,
  underline = true,
  update_in_insert = true,
  severity_sort = true,
})

-- Telescope keymaps
vim.keymap.set("n", "<leader>ff", require("telescope.builtin").find_files)
vim.keymap.set("n", "<leader>fg", require("telescope.builtin").live_grep)
vim.keymap.set("n", "<leader>fr", require("telescope.builtin").resume)

-- Format
vim.keymap.set("n", "<leader>f", vim.lsp.buf.format)

-- LSP Navigation
vim.keymap.set("n", "gd", vim.lsp.buf.definition)
vim.keymap.set("n", "gr", vim.lsp.buf.references)
vim.keymap.set("n", "gi", vim.lsp.buf.implementation)
vim.keymap.set("n", "gy", vim.lsp.buf.type_definition)
vim.keymap.set("n", "K", vim.lsp.buf.hover)

-- Jump to next/previous diagnostic
vim.keymap.set("n", "]d", vim.diagnostic.goto_next)
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev)

-- Clear search 
vim.keymap.set('n', '<Esc>', ':noh<CR>', { noremap = true })

-- gopls format
vim.keymap.set('n', '<leader>fmt', vim.lsp.buf.format, { noremap = true })

-- gopls format on save
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.go",
  callback = function()
    vim.lsp.buf.format()
  end,
})

-- gopls goimport
vim.keymap.set("n", "<leader>i", function()
    vim.lsp.buf.code_action({
        context = {
            only = { "source.organizeImports" },
        },
        apply = true,
    })
    end, { noremap = true })

-- Center to cursor
vim.keymap.set("", "<leader>z", "zz", { noremap = true })

-- Refs/quickfix list
vim.keymap.set('n', '<leader>qf', vim.diagnostic.setqflist, { noremap = true })
vim.keymap.set('n', '<leader>co', ':copen<CR>', { noremap = true })
vim.keymap.set('n', '<leader>cc', ':cclose<CR>', { noremap = true })

-- Traverse buffer splits
vim.keymap.set("n", "<C-h>", "<C-w>h", { noremap = true })
vim.keymap.set("n", "<C-j>", "<C-w>j", { noremap = true })
vim.keymap.set("n", "<C-k>", "<C-w>k", { noremap = true })
vim.keymap.set("n", "<C-l>", "<C-w>l", { noremap = true })


