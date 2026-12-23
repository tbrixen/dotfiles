return {
  {
    "catppuccin/nvim",
    lazy = false,
    name = "catppuccin",
    opts = {
      transparent_background = false,
      flavour = "auto",
      background = { -- :h background
        light = "latte",
        dark = "mocha",
      },
      integrations = {
        which_key = false,
        leap = true,
        neotree = true,
        noice = true,
        lsp_trouble = true,
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      -- The generic name can load Neovim's bundled theme instead of the plugin.
      colorscheme = "catppuccin-mocha",
    },
  },
  {
    "nvim-lualine/lualine.nvim",
    opts = { options = { theme = "catppuccin" } },
  },
}
