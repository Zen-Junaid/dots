return {
    "olimorris/codecompanion.nvim",
    tag = "v16.3.0",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-treesitter/nvim-treesitter",
        { "stevearc/dressing.nvim", opts = {} },
    },
    config = function()
        require("codecompanion").setup({
            adapters = {
                copilot = function()
                    return require("codecompanion.adapters").extend("copilot", {
                        schema = {
                            model = {
                                default = "claude-3.5-sonnet",
                            },
                        },
                    })
                end,
                gemini = function()
                    return require("codecompanion.adapters").extend("gemini", {
                        env = {
                            api_key = function()
                                local key_file = vim.fn.expand("~/.gemini_api_key")
                                if vim.fn.filereadable(key_file) == 1 then
                                    local lines = vim.fn.readfile(key_file)
                                    if lines and #lines > 0 and vim.trim(lines[1]) ~= "" then
                                        return vim.trim(lines[1])
                                    end
                                end
                                return os.getenv("GEMINI_API_KEY")
                            end,
                        },
                        schema = {
                            model = {
                                default = "gemini-flash-lite-latest",
                                choices = {
                                    ["gemini-flash-lite-latest"] = { opts = { has_vision = true } },
                                    ["gemini-3.5-flash-lite"] = { opts = { has_vision = true } },
                                    ["gemini-3.1-flash-lite"] = { opts = { has_vision = true } },
                                },
                            },
                        },
                    })
                end,
                server_bridge = function()
                    return require("codecompanion.adapters").extend("openai_compatible", {
                        name = "server_bridge",
                        formatted_name = "Server Bridge (Tailscale)",
                        env = {
                            url = "http://100.103.113.63:10531",
                            chat_url = "/v1/chat/completions",
                            models_endpoint = "/v1/models",
                            api_key = "not-needed",
                        },
                        schema = {
                            model = {
                                default = "gemini-3.8-flash-high",
                            },
                        },
                    })
                end,
            },
            strategies = {
                chat = {
                    adapter = "copilot",
                },
                inline = {
                    adapter = "copilot",
                },
                cmd = {
                    adapter = "copilot",
                },
            },
        })

        -- Keybindings
        vim.keymap.set({ "n", "v" }, "<leader>aa", "<cmd>CodeCompanionActions<cr>", { desc = "CodeCompanion: Actions / Palette", silent = true })
        vim.keymap.set({ "n", "v" }, "<leader>ac", "<cmd>CodeCompanionChat Toggle<cr>", { desc = "CodeCompanion: Toggle Chat Buffer", silent = true })
        vim.keymap.set({ "n", "v" }, "<leader>ai", "<cmd>CodeCompanion<cr>", { desc = "CodeCompanion: Inline Prompt / Assist", silent = true })
        vim.keymap.set("v", "<leader>ap", "<cmd>CodeCompanionChat Add<cr>", { desc = "CodeCompanion: Add visual selection to chat", silent = true })
    end,
}
