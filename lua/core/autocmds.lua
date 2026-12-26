local group = augroup("UserConfig", { clear = true })

local function au(event, opts)
  opts.group = group
  autocmd(event, opts)
end

-----------------------------------------------------------
-- Editing
-----------------------------------------------------------

-- Return to the last cursor position
au("BufReadPost", {
  callback = function(args)
    local mark = api.nvim_buf_get_mark(args.buf, '"')
    if mark[1] > 0 and mark[1] <= api.nvim_buf_line_count(args.buf) then
      cmd('normal! g`"zz')
    end
  end,
})

-- Highlight yanked text: blue for the system clipboard, white otherwise
local function yank_colors()
  api.nvim_set_hl(0, "YankClipboard", { fg = "black", bg = "LightBlue", bold = true })
  api.nvim_set_hl(0, "YankNormal", { fg = "black", bg = "white", bold = true })
end
yank_colors()
au("ColorScheme", { callback = yank_colors })
au("TextYankPost", {
  callback = function()
    local event = vim.v.event
    local clipboard = event.regname == "+" or event.regname == "*"
    ;(vim.hl or vim.highlight).on_yank({
      higroup = clipboard and "YankClipboard" or "YankNormal",
      timeout = clipboard and 190 or 40,
    })
    -- Leave the cursor at the end of an ordinary yank
    if event.operator == "y" then
      vim.schedule(function() cmd("normal! `]") end)
    end
  end,
})

-- Don't continue comments onto new lines
au("BufEnter", { command = "set fo-=c fo-=r fo-=o" })

-----------------------------------------------------------
-- Filetypes
-----------------------------------------------------------

-- Keep 4 spaces where the bundled ftplugins would change it
au("FileType", {
  pattern = { "xml", "html", "xhtml", "css", "scss", "javascript", "typescript", "yaml", "lua", "sql" },
  command = "setlocal shiftwidth=4 tabstop=4",
})

-- Autosave markdown
au("InsertLeave", { pattern = "*.md", command = "update" })

if g.IS_LINUX then
  au("BufWritePost", {
    pattern = "~/.config/i3/config",
    command = "silent !i3-msg restart && notify-send 'Reloaded i3 :)'",
  })
end

-----------------------------------------------------------
-- Terminal
-----------------------------------------------------------
api.nvim_create_user_command("Term", "botright vsplit | terminal", { desc = "Terminal on the right" })

au("TermOpen", { command = "setlocal listchars= nonumber norelativenumber nocursorline" })
au({ "TermOpen", "BufEnter" }, {
  pattern = "term://*",
  callback = function(ev)
    -- The dashboard runs its git status in a background terminal: only enter
    -- insert mode if the terminal is still focused once things settle
    vim.schedule(function()
      if api.nvim_get_current_buf() == ev.buf then cmd.startinsert() end
    end)
  end,
})
au("BufLeave", { pattern = "term://*", command = "stopinsert" })
