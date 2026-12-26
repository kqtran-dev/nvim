-- Server settings live in after/lsp/<server>.lua. Every server installed
-- through Mason is enabled automatically.
return {
  {
    "williamboman/mason.nvim",
    build = ":MasonUpdate",
    cmd = "Mason",
    opts = {},
  },
  {
    "williamboman/mason-lspconfig.nvim",
    event = "User FilePost",
    dependencies = {
      "williamboman/mason.nvim",
      "neovim/nvim-lspconfig",
      "saghen/blink.cmp", -- registers its completion capabilities for all servers
    },
    opts = {
      ensure_installed = { "pyright", "lua_ls", "jsonls", "powershell_es", "rust_analyzer" },
    },
  },
}
