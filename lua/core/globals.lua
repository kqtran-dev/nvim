-- Shorthands used throughout this config
_G.g       = vim.g
_G.opt     = vim.opt
_G.api     = vim.api
_G.cmd     = vim.cmd
_G.uv      = vim.uv
_G.set     = vim.keymap.set
_G.augroup = vim.api.nvim_create_augroup
_G.autocmd = vim.api.nvim_create_autocmd

-- Must be set before any mapping or plugin spec is evaluated
g.mapleader = " "
g.maplocalleader = "\\"

-- Platform flags
local sysname = uv.os_uname().sysname
g.IS_WSL     = vim.fn.has("wsl") == 1 or vim.env.WSL_INTEROP ~= nil
g.IS_MACOS   = sysname == "Darwin"
g.IS_WINDOWS = vim.fn.has("win32") == 1
g.IS_LINUX   = sysname == "Linux" and not g.IS_WSL
