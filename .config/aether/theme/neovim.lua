return {
  {
    "bjarneo/aether.nvim",
    branch = "v3",
    name = "aether",
    priority = 1000,
    opts = {
      colors = {
        bg         = "#040209",
        dark_bg    = "#030207",
        darker_bg  = "#020105",
        lighter_bg = "#1d1b22",

        fg         = "#f6dde6",
        dark_fg    = "#b9a6ad",
        light_fg   = "#f7e2ea",
        bright_fg  = "#f8e6ec",
        muted      = "#636268",

        red        = "#9a1818",
        yellow     = "#cb3c1a",
        orange     = "#a93b3b",
        green      = "#a7140c",
        cyan       = "#737373",
        blue       = "#796e6d",
        purple     = "#5a555d",
        brown      = "#652323",

        bright_red    = "#940f00",
        bright_yellow = "#ffa07e",
        bright_green  = "#b31200",
        bright_cyan   = "#737373",
        bright_blue   = "#4e4746",
        bright_purple = "#4e4746",

        accent               = "#7c0d03",
        cursor               = "#f6dde6",
        foreground           = "#f6dde6",
        background           = "#040209",
        selection             = "#1d1b22",
        selection_foreground = "#f6dde6",
        selection_background = "#1d1b22",
      },
    },
    -- set up hot reload
    config = function(_, opts)
      require("aether").setup(opts)
      vim.cmd.colorscheme("aether")
      require("aether.hotreload").setup()
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "aether",
    },
  },
}
