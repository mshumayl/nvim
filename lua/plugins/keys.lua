return {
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
