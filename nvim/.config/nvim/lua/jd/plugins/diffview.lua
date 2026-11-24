return {
    "sindrets/diffview.nvim",
    cmd = {
        "DiffviewOpen",
        "DiffviewClose",
        "DiffviewToggleFiles",
        "DiffviewFocusFiles",
        "DiffviewRefresh",
        "DiffviewFileHistory",
    },
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-tree/nvim-web-devicons",
    },
    keys = {
        { "<leader>dv", "<cmd>DiffviewOpen<cr>", desc = "Diffview Open (Side-by-side split review)" },
        { "<leader>dc", "<cmd>DiffviewClose<cr>", desc = "Diffview Close" },
        { "<leader>dh", "<cmd>DiffviewFileHistory %<cr>", desc = "Diffview Current File History" },
        { "<leader>dH", "<cmd>DiffviewFileHistory<cr>", desc = "Diffview Project History" },
    },
    opts = {
        enhanced_diff_hl = true,
        use_icons = true,
    },
}
