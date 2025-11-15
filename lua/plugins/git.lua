return {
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
