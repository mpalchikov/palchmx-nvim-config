return {
    "letorbi/vim-colors-modern-borland",
    lazy = false,
    priority = 1000,
    config = function()
        vim.opt.cursorline = true

        vim.api.nvim_create_autocmd("ColorScheme", {
            group = vim.api.nvim_create_augroup("ModernBorlandCursorLine", { clear = true }),
            pattern = { "modern-borland", "borland" },
            callback = function()
                vim.api.nvim_set_hl(0, "CursorLine", { bg = "#205898" })
                vim.api.nvim_set_hl(0, "MatchParen", { fg = "#000000", bg = "#ffa857" })
                vim.api.nvim_set_hl(0, "DiagnosticUnderlineWarn", { undercurl = true, sp = "#ffff57" })
                vim.api.nvim_set_hl(0, "@property.json", { link = "@tag" })
                vim.api.nvim_set_hl(0, "@property.yaml", { link = "@tag" })

                local type_groups = {
                    "@type.c_sharp",
                    "@type.definition.c_sharp",
                    "@lsp.type.type.cs",
                    "@lsp.type.class.cs",
                    "@lsp.type.interface.cs",
                    "@lsp.type.struct.cs",
                    "@lsp.type.enum.cs",
                    "@lsp.type.typeParameter.cs",
                    "@lsp.type.delegate.cs",
                }

                for _, group in ipairs(type_groups) do
                    vim.api.nvim_set_hl(0, group, { fg = "#57ff57" })
                end

                vim.api.nvim_set_hl(0, "@module.c_sharp", { link = "Comment" })
                vim.api.nvim_set_hl(0, "@lsp.type.namespace.cs", { link = "Comment" })

                local keyword_groups = {
                    "@keyword.c_sharp",
                    "@keyword.coroutine.c_sharp",
                    "@keyword.directive.c_sharp",
                    "@keyword.directive.define.c_sharp",
                    "@keyword.exception.c_sharp",
                    "@keyword.import.c_sharp",
                    "@keyword.modifier.c_sharp",
                    "@keyword.operator.c_sharp",
                    "@keyword.repeat.c_sharp",
                    "@keyword.type.c_sharp",
                    "@type.builtin.c_sharp",
                    "@variable.builtin.c_sharp",
                    "@lsp.type.keyword.cs",
                    "@lsp.type.modifier.cs",
                }

                for _, group in ipairs(keyword_groups) do
                    vim.api.nvim_set_hl(0, group, { fg = "#ffa857" })
                end

                local member_groups = {
                    "@function.c_sharp",
                    "@function.call.c_sharp",
                    "@function.method.c_sharp",
                    "@function.method.call.c_sharp",
                    "@property.c_sharp",
                    "@variable.member.c_sharp",
                    "@lsp.type.function.cs",
                    "@lsp.type.method.cs",
                    "@lsp.type.extensionMethod.cs",
                    "@lsp.type.property.cs",
                }

                for _, group in ipairs(member_groups) do
                    vim.api.nvim_set_hl(0, group, { fg = "#ffff57" })
                end

                local constant_groups = {
                    "@boolean.c_sharp",
                    "@number.c_sharp",
                    "@number.float.c_sharp",
                    "@string.c_sharp",
                    "@string.escape.c_sharp",
                    "@character.c_sharp",
                    "@constant.c_sharp",
                    "@constant.builtin.c_sharp",
                    "@lsp.type.boolean.cs",
                    "@lsp.type.number.cs",
                    "@lsp.type.string.cs",
                    "@lsp.type.constant.cs",
                }

                for _, group in ipairs(constant_groups) do
                    vim.api.nvim_set_hl(0, group, { fg = "#ffa857" })
                end

                local control_groups = {
                    "@keyword.conditional.c_sharp",
                    "@keyword.conditional.ternary.c_sharp",
                    "@keyword.return.c_sharp",
                    "@lsp.type.controlKeyword.cs",
                    "@lsp.typemod.keyword.controlFlow.cs",
                }

                for _, group in ipairs(control_groups) do
                    vim.api.nvim_set_hl(0, group, { fg = "#ffa857" })
                end
            end,
        })

        vim.cmd.colorscheme("modern-borland")
    end,
}
