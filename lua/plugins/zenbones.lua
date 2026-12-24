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
            lighten_cursor_line = 10,
            lighten_comments = 45,
            italic_comments = false,
        }

        vim.g.rosebones = {
           darkness = "stark",
            lighten_comments = 45,
        }

        vim.api.nvim_create_autocmd("ColorScheme", {
            group = vim.api.nvim_create_augroup("ForestbonesHighlights", { clear = true }),
            pattern = "forestbones",
            callback = function()
                local lush = require("lush")
                local base = require("forestbones")
                local palette = require("forestbones.palette")[vim.o.background]

                local specs = lush.parse(function()
                    return {
                        Boolean { base.Boolean, gui = "NONE" },
                        Constant { base.Constant, gui = "NONE" },
                        String { base.String, fg = palette.leaf, gui = "NONE" },
                    }
                end)

                lush.apply(specs)

                local markdown_bold = { fg = palette.wood.hex, bold = true }
                vim.api.nvim_set_hl(0, "@markup.strong.markdown_inline", markdown_bold)
                vim.api.nvim_set_hl(0, "markdownBold", markdown_bold)

                local markdown_heading = vim.api.nvim_get_hl(0, { name = "Title", link = false })
                markdown_heading.fg = vim.api.nvim_get_hl(0, { name = "Type", link = false }).fg

                for level = 1, 6 do
                    vim.api.nvim_set_hl(0, "@markup.heading." .. level .. ".markdown", markdown_heading)
                    vim.api.nvim_set_hl(0, "markdownH" .. level, markdown_heading)
                end
            end,
        })

        vim.cmd.colorscheme("forestbones")
    end
}
