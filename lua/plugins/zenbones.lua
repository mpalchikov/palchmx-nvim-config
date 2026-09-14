return {
    "zenbones-theme/zenbones.nvim",
    -- Optionally install Lush. Allows for more configuration or extending the colorscheme
    -- If you don't want to install lush, make sure to set g:zenbones_compat = 1
    -- In Vim, compat mode is turned on as Lush only works in Neovim.
    dependencies = "rktjmp/lush.nvim",
    lazy = false,
    priority = 1000,
    -- you can set set configuration options here
    config = function()
        vim.g.forestbones = {
            -- Forestbones is currently using Neovim's dark background variant.
            -- "stark" lowers its base background; `lightness` only applies to
            -- the light variant and is therefore ignored here.
            darkness = "stark",
            lighten_comments = 45,
            italic_comments = false,
            italic_strings = false,
        }

        vim.g.rosebones = {
           darkness = "stark",
            lighten_comments = 45,
        }

        vim.cmd.colorscheme("forestbones")
        vim.api.nvim_set_hl(0, "String", { fg = "#A9C181" })
    end
}
