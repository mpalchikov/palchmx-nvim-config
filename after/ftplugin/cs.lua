local buffer = vim.api.nvim_get_current_buf()

vim.api.nvim_create_autocmd("BufWinEnter", {
    buffer = buffer,
    desc = "Fold the top C# using directives",
    callback = function()
        if vim.wo.foldmethod ~= "manual" or not vim.wo.foldenable then
            return
        end

        local parser = vim.treesitter.get_parser(buffer, "c_sharp", { error = false })
        if not parser then
            return
        end

        local tree = parser:parse()[1]
        if not tree then
            return
        end

        local first_line, last_line

        for node in tree:root():iter_children() do
            local kind = node:type()

            if kind == "using_directive" then
                local start_row, _, end_row = node:range()
                first_line = first_line or start_row + 1
                last_line = end_row + 1
            else
                local is_header = kind == "extern_alias_directive" or kind == "preproc_nullable"
                if kind ~= "comment" and (first_line or not is_header) then
                    break
                end
            end
        end

        if not first_line or first_line == last_line or vim.fn.foldlevel(first_line) > 0 then
            return
        end

        vim.cmd.fold({ range = { first_line, last_line } })
    end,
})
