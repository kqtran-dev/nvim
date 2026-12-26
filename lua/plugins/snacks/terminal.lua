return {
  "folke/snacks.nvim",
  lazy = false,
  keys = {
    { "<leader>~", function() require("core.terminal").toggle() end, mode = { "n", "t" }, desc = "Toggle terminal" },
    { "<leader>~", function() require("core.terminal").send_selection() end, mode = "x", desc = "Send selection to terminal" },
    { "<leader>q", function() require("core.terminal").kill() end, desc = "Kill terminal" },
  },
  opts = {
    terminal = {
      win = { wo = { winbar = "" } },
    },
  },
}
