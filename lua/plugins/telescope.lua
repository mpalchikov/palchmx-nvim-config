return {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim", "nvim-telescope/telescope-ui-select.nvim" },
    config = function()
        local actions = require("telescope.actions")
        local builtin = require("telescope.builtin")
        local previewers = require("telescope.previewers")
        local themes = require("telescope.themes")
        local flex_flip_columns = 180
        local compact_preview_height = 0.5

        local symbol_colors = {
            Class = { dark = "#e5c07b", light = "#78520c" },
            Constant = { dark = "#e5a678", light = "#8e4519" },
            Field = { dark = "#e5a5bd", light = "#8d3560" },
            Function = { dark = "#83d3d6", light = "#146569" },
            Method = { dark = "#8ab4f8", light = "#265a9f" },
            Property = { dark = "#a3d494", light = "#386735" },
            Struct = { dark = "#c2a3ed", light = "#654293" },
            Variable = { dark = "#c2c9d6", light = "#4e586b" },
        }

        local symbol_highlights = {}

        local function set_symbol_highlights()
            for kind, colors in pairs(symbol_colors) do
                local group = "TelescopeDocumentSymbol" .. kind
                symbol_highlights[kind] = group
                vim.api.nvim_set_hl(0, group, { fg = colors[vim.o.background] })
            end
        end

        set_symbol_highlights()

        vim.api.nvim_create_autocmd("ColorScheme", {
            group = vim.api.nvim_create_augroup("TelescopeDocumentSymbolHighlights", { clear = true }),
            callback = set_symbol_highlights,
        })

        require("telescope").setup({
            extensions = {
                ["ui-select"] = {
                    themes.get_cursor() -- Apply cursor theme to ui-select
                }
            },
            pickers = {
                buffers = {
                    layout_config = {
                        vertical = {
                            preview_height = compact_preview_height,
                        },
                    },
                    mappings = {
                        n = {
                            ["<C-d>"] = actions.delete_buffer,
                        },
                    },
                },
                live_grep = {
                    layout_config = {
                        vertical = {
                            preview_height = compact_preview_height,
                        },
                        horizontal = {
                            preview_width = 0.5,
                        },
                    },
                },
                find_files = {
                    layout_config = {
                        vertical = {
                            preview_height = compact_preview_height,
                        },
                        horizontal = {
                            preview_width = 0.7,
                        },
                    }
                },
                lsp_document_symbols = {
                    sorting_strategy = "ascending",
                    symbol_width = 80,
                    symbol_highlights = symbol_highlights,
                    layout_config = {
                        vertical = {
                            preview_height = compact_preview_height,
                        },
                    },
                },
                lsp_references = {
                    layout_strategy = "flex",
                    fname_width = 100,
                    show_line = true,
                    trim_text = true,
                },
                diagnostics = {
                    layout_strategy = "flex",
                    previewer = false,
                }
            },
            defaults = {
                layout_strategy = "flex",
                results_title = false,
                layout_config = {
                    width = 0.95,
                    height = 0.95,
                    flex = {
                        flip_columns = flex_flip_columns,
                    },
                    vertical = {
                        prompt_position = "bottom",
                        mirror = false,
                        preview_height = 0.75
                    },
                    horizontal = {
                        preview_width = 0.5
                    },
                    preview_cutoff = 0,
                },
                path_display = { "smart" }, -- or "truncate", "filename", or a custom function
                preview = {
                    treesitter = true,
                },
                dynamic_preview_title = true,
            }
        })

        require("telescope").load_extension("ui-select")

        vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
        vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live grep" })
        vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Telescope buffers" })
        vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help tags" })
        vim.keymap.set("n", "<leader>fr", builtin.lsp_references, { desc = "Telescope LSP references" })
        vim.keymap.set("n", "<leader>fd", builtin.diagnostics, { desc = "Telescope Diagnostics"})

        vim.keymap.set("n", "<leader>fu", function()
            local result = vim.system(
                { "git", "rev-parse", "--show-toplevel" },
                { cwd = vim.fn.getcwd(), text = true }
            ):wait()

            if result.code ~= 0 then
                vim.notify("Cannot find the Git root for the current directory.", vim.log.levels.WARN)
                return
            end

            local git_root = result.stdout:gsub("\n$", "")

            local delta_pager = table.concat({
                "delta --dark --paging=never --true-color=always",
                "--syntax-theme='Visual Studio Dark+'",
                "--file-style='#61afef'",
            }, " ")

            builtin.git_status({
                cwd = git_root,
                layout_strategy = "flex",
                layout_config = {
                    flex = {
                        flip_columns = flex_flip_columns,
                    },
                    horizontal = {
                        preview_width = 0.65,
                    },
                    vertical = {
                        preview_height = 0.5,
                    },
                },
                previewer = previewers.new_termopen_previewer({
                    cwd = git_root,
                    title = "Git File Diff Preview (delta)",
                    get_command = function(entry, status)
                        if not entry or not entry.value or entry.value == "" then
                            return nil
                        end

                        vim.api.nvim_set_hl(0, "DeltaPreviewNormal", { fg = "#d4d4d4", bg = "#1e1e1e" })

                        vim.api.nvim_win_call(status.layout.preview.winid, function()
                            vim.opt_local.winhighlight:append({
                                Normal = "DeltaPreviewNormal",
                                NormalNC = "DeltaPreviewNormal",
                            })
                        end)

                        if entry.status == "??" or entry.status == "A " then
                            return {
                                "git",
                                "-c",
                                "color.ui=always",
                                "-c",
                                "core.pager=" .. delta_pager,
                                "diff",
                                "--no-index",
                                "--",
                                "/dev/null",
                                entry.value,
                            }
                        end

                        return {
                            "git",
                            "-c",
                            "color.ui=always",
                            "-c",
                            "core.pager=" .. delta_pager,
                            "diff",
                            "HEAD",
                            "--",
                            entry.value,
                        }
                    end,
                }),
            })
        end, { desc = "Telescope git status (uncommitted files)" })

        vim.keymap.set("n", "<leader>ss", builtin.lsp_document_symbols, { desc = "[S]earch [S]ymbols (Document)" })

        vim.keymap.set(
            "n",
            "<leader>sd",
            function()
                builtin.diagnostics(
                    themes.get_dropdown({
                        bufnr = 0,
                        previewer = false,
                        layout_config = { width = 0.8, height = 0.6 }
                    }))
            end,
            { desc = "Telescope Diagnostics (current buffer)"})

        vim.keymap.set(
            "n",
            "<leader>sh",
            function()
                require("gitsigns").setqflist(0, {
                    use_location_list = true,
                    nr = 0,
                    open = false,
                }, function(err)
                    if err then
                        vim.notify("Gitsigns hunk collection failed: " .. err, vim.log.levels.ERROR)
                        return
                    end

                    builtin.loclist(
                        themes.get_dropdown({
                            previewer = false,
                            layout_config = { width = 0.8, height = 0.6 },
                        })
                    )
                end)
            end,
            { desc = "Telescope Hunks (current buffer)" })

        vim.keymap.set('n', '<leader>?', require('telescope.builtin').keymaps, { desc = 'Search keymaps' })
    end
}
