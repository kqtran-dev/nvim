local M = {}

local function bootstrap()
  local path = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
  if not uv.fs_stat(path) then
    local repo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", repo, path })
    if vim.v.shell_error ~= 0 then
      api.nvim_echo({
        { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
        { out, "WarningMsg" },
        { "\nPress any key to exit..." },
      }, true, {})
      vim.fn.getchar()
      os.exit(1)
    end
  end
  opt.rtp:prepend(path)
end

-- `User FilePost`: fires once, after the first screen is drawn AND a real file
-- is open. LSP and similar plugins hang off this, so they never delay launch.
local function register_file_post()
  local function is_file(buf)
    return api.nvim_buf_is_loaded(buf) and api.nvim_buf_get_name(buf) ~= "" and vim.bo[buf].buftype == ""
  end
  local function fire()
    vim.schedule(function()
      api.nvim_exec_autocmds("User", { pattern = "FilePost", modeline = false })
    end)
  end

  autocmd("User", {
    pattern = "VeryLazy",
    once = true,
    callback = function()
      if vim.iter(api.nvim_list_bufs()):any(is_file) then return fire() end
      autocmd({ "BufReadPost", "BufNewFile" }, {
        callback = function(ev)
          if is_file(ev.buf) then
            fire()
            return true -- done, remove this autocmd
          end
        end,
      })
    end,
  })
end

function M.setup(profile)
  bootstrap()
  register_file_post()
  require("lazy").setup({
    spec = vim.tbl_map(function(mod) return { import = mod } end, profile.plugins),
    -- Both of these run in the background forever: the checker spawns a git
    -- process per plugin, change detection polls every spec file.
    checker = { enabled = false },
    change_detection = { enabled = not g.IS_WINDOWS, notify = false },
    performance = { rtp = { disabled_plugins = require("core.builtins").files } },
  })
end

return M
