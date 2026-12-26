-- One profile per kind of machine. `plugins` is the list of spec modules handed
-- to lazy.nvim: a directory ("plugins.ui") or a single file ("plugins.ui.smear").
local M = {}

local full = { "plugins.editing", "plugins.snacks", "plugins.ui", "plugins.utils" }

M.profiles = {
  macos = { plugins = vim.list_extend({ "plugins.db" }, full) },
  linux = { plugins = full },
  wsl = { plugins = full },

  -- Security software makes every file read and process launch slow here, so
  -- this is an explicit list. Add to it one line at a time and re-measure.
  windows = {
    plugins = {
      "plugins.editing.blink",
      "plugins.editing.nvim-autopairs",
      "plugins.editing.nvim-treesitter",
      "plugins.editing.nvim-treesitter-textobjects",
      "plugins.editing.osc52",
      "plugins.editing.vim-surround",
      "plugins.snacks.dashboard",
      "plugins.snacks.picker",
      "plugins.snacks.terminal",
      "plugins.ui.colorscheme",
      "plugins.ui.smear",
      "plugins.ui.transparent",
      "plugins.ui.vim-searchindex",
      "plugins.utils.markdown",
      "plugins.utils.mason",
      "plugins.utils.which-key",
    },
  },

  -- Small remote box: no picker, so netrw stays enabled
  minimal = {
    netrw = true,
    plugins = { "plugins.editing.blink", "plugins.editing.osc52" },
  },

  -- vscode-neovim on any OS
  vscode = {},
}

local function detect()
  -- Override for testing or a one-off: NVIM_PROFILE=windows nvim
  local forced = vim.env.NVIM_PROFILE
  if forced and M.profiles[forced] then return forced end

  if g.vscode then return "vscode" end
  if g.IS_WSL then return "wsl" end
  if uv.os_gethostname():match("cor089z02") then return "minimal" end
  if g.IS_WINDOWS then return "windows" end
  if g.IS_MACOS then return "macos" end
  return "linux"
end

function M.current()
  local name = detect()
  return vim.tbl_extend("force", { name = name }, M.profiles[name])
end

return M
