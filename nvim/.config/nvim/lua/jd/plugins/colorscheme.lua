return {
    "gbprod/nord.nvim",
    priority = 1000,
    config = function()
        require("nord").setup({
            -- Deepen Polar Night backgrounds while keeping Frost/Aurora accents.
            on_colors = function(colors)
                colors.polar_night.origin = "#161920"
                colors.polar_night.bright = "#1d212a"
                colors.polar_night.brighter = "#262b36"
                colors.polar_night.brightest = "#323947"
            end,
        })
        vim.cmd([[colorscheme nord]])
    end,
}
