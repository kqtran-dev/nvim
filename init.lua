-- Startup order: globals -> profile (which machine is this?) -> options/keymaps -> plugins.
-- To change what a machine loads, edit lua/core/profiles.lua.
vim.loader.enable()

require("core.globals")

local profile = require("core.profiles").current()
g.config_profile = profile.name

require("core.builtins").disable(profile)
require("core.set")
require("core.remap")

-- VS Code draws its own UI, so it only gets options and keymaps.
if profile.plugins then
  require("core.autocmds")
  if profile.name == "windows" then
    require("core.lsp")
  end
  require("core.lazy").setup(profile)
end
