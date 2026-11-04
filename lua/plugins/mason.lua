return {
    "williamboman/mason.nvim",
    dependencies = {
        {
            "WhoIsSethDaniel/mason-tool-installer.nvim",
            opts = {
                ensure_installed = {
                    "lua-language-server",
                    "json-lsp",
                    "roslyn",
                    "tsc",
                },
            },
        },
    },

    opts = {
        registries = {
            "github:mason-org/mason-registry",
            "github:Crashdummyy/mason-registry",
        },
    },
}
