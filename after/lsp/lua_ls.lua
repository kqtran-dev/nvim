-- Overrides on top of nvim-lspconfig's defaults
return {
  -- One nested group = equal priority, so the nearest marker wins. The default
  -- ranks .luarc.json above .git and would pick a stray one in $HOME.
  root_markers = {
    { ".luarc.json", ".luarc.jsonc", ".luacheckrc", ".stylua.toml", "stylua.toml", "selene.toml", ".git" },
  },
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      diagnostics = {
        globals = { "vim" },
        disable = { "missing-parameters", "missing-fields" },
      },
      workspace = {
        library = vim.api.nvim_get_runtime_file("", true),
        checkThirdParty = false,
      },
      telemetry = { enable = false },
      format = { enable = false },
      hint = { enable = true },
    },
  },
}
