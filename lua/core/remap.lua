-- Leader is set in core/globals.lua. Plugin mappings live with their specs.

set("n", "<leader>rw", function()
  if _G.Snacks then Snacks.explorer() else cmd.Ex() end
end, { desc = "File explorer" })

-- Move the selected lines up/down, like Sublime
set("x", "<C-S-Up>", ":m '<-2<CR>gv=gv")
set("x", "<C-S-Down>", ":m '>+1<CR>gv=gv")
set("x", "<C-S-K>", ":m '<-2<CR>gv=gv")
set("x", "<C-S-J>", ":m '>+1<CR>gv=gv")

-- Keep the cursor centered
set("n", "<C-d>", "<C-d>zz")
set("n", "<C-u>", "<C-u>zz")
set("n", "n", "nzzzv")
set("n", "N", "Nzzzv")

-- Clipboard
set("x", "<leader>p", '"_dP', { desc = "Paste, keeping the register" })
set("x", "<leader>y", '"+y', { desc = "Yank to clipboard" })
set("n", "<leader>y", '^v$"+y', { desc = "Yank line to clipboard" })
set("n", "<leader>Y", '"+Y', { desc = "Yank to end of line to clipboard" })
set("n", "<leader>yA", 'ggVG"+y', { desc = "Yank file to clipboard" })
set("n", "<leader>yim", '`{v`}"+y', { desc = "Yank paragraph to clipboard" })

-- Start/end of line
set("n", "gh", "^")
set("n", "gl", "g_")

-- Buffers and tabs
set("n", "<leader>b", ":ls<CR>:b<Space>", { desc = "Switch buffer" })
set("n", "<leader>h", "<cmd>tabprevious<CR>", { desc = "Previous tab" })
set("n", "<leader>l", "<cmd>tabnext<CR>", { desc = "Next tab" })
set("n", "<leader>tn", "<cmd>tabnew<CR>", { desc = "New tab" })

-- Markdown
set("v", "<leader>b", 'c**<C-r>"**<Esc>', { desc = "Bold selection" })
set("v", "<leader>i", 'c*<C-r>"*<Esc>', { desc = "Italic selection" })
set("i", "<C-b>", "****<Left><Left>", { desc = "Start bold" })

-- Insert mode movement
set("i", "<C-j>", "<Down>")
set("i", "<C-k>", "<Up>")
set("i", "<C-h>", "<C-o>b")
set("i", "<C-l>", "<C-o>w")
