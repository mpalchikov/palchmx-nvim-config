local function tmux_pane()
    local pane = vim.env.TMUX_PANE
    if vim.env.TMUX and pane and pane:match("^%%%d+$") then
        return pane
    end
end

local function register_notification_target()
    local pane = tmux_pane()
    local server = vim.v.servername
    if not pane or server == "" then
        return
    end

    vim.system({ "tmux", "set-option", "-p", "-t", pane, "@pi_nvim_server", server })
end

local function unzoom_neovim_pane()
    local pane = tmux_pane()
    if not pane then
        return
    end

    vim.system({
        "tmux", "if-shell", "-F", "-t", pane,
        "#{&&:#{window_zoomed_flag},#{pane_active}}",
        "resize-pane -Z -t " .. pane,
    })
end

return {
    "carderne/pi-nvim",
    config = function()
        local pi = require("pi-nvim")

        pi.setup({
            socket_path = nil, -- auto-discover
            set_default_keymaps = true,
        })

        register_notification_target()

        -- Restore the split only after Pi accepts a prompt over the socket.
        local send_raw = pi.send_raw
        pi.send_raw = function(message, callback)
            if message.type ~= "prompt" then
                return send_raw(message, callback)
            end

            return send_raw(message, function(err, response)
                if not err and response and response.ok then
                    unzoom_neovim_pane()
                end

                if callback then
                    callback(err, response)
                end
            end)
        end
    end,
}
