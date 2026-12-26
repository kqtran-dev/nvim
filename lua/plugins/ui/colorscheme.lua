return {
  "catppuccin/nvim",
  name = "catppuccin",
  lazy = false,
  priority = 1000, -- before other plugins, so they pick up its colors
  config = function()
    require("catppuccin").setup({})
    -- Not "catppuccin": Neovim 0.12 bundles its own scheme under that name
    vim.cmd.colorscheme("catppuccin-nvim")
  end,
}
