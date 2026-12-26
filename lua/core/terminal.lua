-- Terminal helpers built on Snacks.terminal (mapped in plugins/snacks/terminal.lua)
local M = {}

local function opts()
  -- Resolved on first use: searching PATH is slow on Windows
  if g.IS_WINDOWS and not M.shell then
    M.shell = vim.fn.executable("pwsh") == 1 and "pwsh" or "cmd"
  end
  return { shell = M.shell }
end

function M.toggle()
  Snacks.terminal.toggle(nil, opts())
end

function M.kill()
  local terminals = Snacks.terminal.list()
  if #terminals == 0 then
    vim.notify("No terminal session running")
  end
  for _, term in ipairs(terminals) do
    api.nvim_buf_delete(term.buf, { force = true }) -- also stops the shell
  end
end

-- Send the visual selection to the terminal, opening one if needed
function M.send_selection()
  local lines = vim.fn.getregion(vim.fn.getpos("v"), vim.fn.getpos("."), { type = vim.fn.mode() })
  api.nvim_feedkeys(vim.keycode("<Esc>"), "nx", false)

  local win = api.nvim_get_current_win()
  local term = Snacks.terminal.get(nil, opts())
  if not term then return end
  term:show()

  local job = vim.b[term.buf].terminal_job_id
  for _, line in ipairs(lines) do
    if line ~= "" then vim.fn.chansend(job, line .. "\r") end
  end

  api.nvim_set_current_win(win)
  cmd.stopinsert()
end

return M
