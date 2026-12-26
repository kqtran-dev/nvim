-- Bundled Neovim plugins this config doesn't use.
-- runtime plugin file -> the variable that marks it as already loaded
local M = {}

local unused = {
  editorconfig = "editorconfig",
  gzip         = "gzip",
  man          = "man",
  matchit      = "matchit",
  matchparen   = "matchparen",
  netrwPlugin  = "netrwPlugin",
  shada        = "shada_plugin",
  spellfile    = "spellfile_plugin",
  tarPlugin    = "tarPlugin",
  tohtml       = "2html_plugin",
  tutor        = "tutor_mode_plugin",
  zipPlugin    = "zipPlugin",
}

-- File names, for lazy.nvim: it then skips reading the files entirely
M.files = {}

function M.disable(profile)
  for file, var in pairs(unused) do
    if not (file == "netrwPlugin" and profile.netrw) then
      g["loaded_" .. var] = 1
      table.insert(M.files, file)
    end
  end
  g.loaded_node_provider = 0
  g.loaded_perl_provider = 0
end

return M
