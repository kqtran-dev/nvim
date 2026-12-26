-- lua/plugins/dadbod.lua
return {
  -- Core DB driver
  { "tpope/vim-dadbod", lazy = true },

  -- UI (tree, saved queries, result buffers, etc.)
  {
    "kristijanhusak/vim-dadbod-ui",
    dependencies = {
      { "tpope/vim-dadbod", lazy = true },
      { "kristijanhusak/vim-dadbod-completion", ft = { "sql", "mysql", "plsql" }, lazy = true },
    },
    cmd = { "DBUI", "DBUIToggle", "DBUIAddConnection", "DBUIFindBuffer" },
    init = function()
      vim.g.db_ui_use_nerd_fonts = 1
      vim.g.db_ui_save_location = vim.fn.stdpath("data") .. "/dbui"
    end,
    keys = {
      { "<leader>du", "<cmd>DBUIToggle<cr>", desc = "DB: Toggle UI (Dadbod UI)" },
      { "<leader>df", "<cmd>DBUIFindBuffer<cr>", desc = "DB: Find DB buffer (Dadbod UI)" },
      { "<leader>da", "<cmd>DBUIAddConnection<cr>", desc = "DB: Add connection (Dadbod UI)" },
    },
  },

  -- Autocomplete source (tables/columns cached)
  { "kristijanhusak/vim-dadbod-completion", ft = { "sql", "mysql", "plsql" } },

  -- Explorer (fuzzy pick objects/actions; we add MSSQL adapter below)
  {
    "tkopets/dadbod-explorer.nvim",
    dependencies = { "tpope/vim-dadbod" }, -- pickers use vim.ui.select, i.e. Snacks
    cmd = { "DadbodExplorer" },
    config = function()
      local de = require("dadbod-explorer")
      de.setup({
        -- these mappings are from the plugin README
        mappings = {
          n = {
            ["<leader>de"] = "explore",
            ["<leader>do"] = "list_objects",
            ["<leader>dd"] = "describe",
            ["<leader>ds"] = "show_sample",
            ["<leader>dw"] = "show_filter",
            ["<leader>dy"] = "yank_columns",
            ["<leader>dv"] = "show_distribution",
          },
        },
      })

      -- Register MSSQL adapter + extra “SSMS-ish” actions for both mysql/mssql
      require("db_mssql_adapter").register()
      require("db_explorer_extras").register()
    end,
    keys = {
      { "<leader>de", function() require("dadbod-explorer").explore() end, desc = "DB: Explorer (fuzzy)" },
      { "<leader>do", function() require("dadbod-explorer").action("list_objects")() end, desc = "DB: List objects (fuzzy)" },
      { "<leader>dy", function() require("dadbod-explorer").action("yank_columns")() end, desc = "DB: Yank columns" },
    },
  },
}
