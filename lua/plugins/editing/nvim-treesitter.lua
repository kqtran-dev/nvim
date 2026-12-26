local parsers = {
  "bash", "lua", "powershell", "python", "regex", "vim", "vimdoc",
}

-- Each parser is compiled locally, so Windows sticks to the list above
if not g.IS_WINDOWS then
  vim.list_extend(parsers, {
    "comment", "css", "git_config", "git_rebase", "gitcommit", "gitignore", "html",
    "json", "luadoc", "markdown", "markdown_inline", "rust",
  })
end

-- After a plugin update, a parser that hasn't been rebuilt yet can reject the
-- new queries, which would raise an error on every redraw.
local outdated = {}
local function query_ok(lang)
  if outdated[lang] then return false end
  if pcall(vim.treesitter.query.get, lang, "highlights") then return true end
  outdated[lang] = true
  -- One combined message, after the first screen, so it never needs an ENTER
  vim.defer_fn(function()
    local langs = vim.tbl_keys(outdated)
    table.sort(langs)
    vim.notify_once("Outdated treesitter parsers, run :TSUpdate (" .. table.concat(langs, ", ") .. ")", vim.log.levels.WARN)
  end, 500)
  return false
end

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",
    lazy = false, -- the main branch doesn't support lazy-loading
    config = function()
      -- Highlight any filetype that has a parser; others keep regex syntax
      autocmd("FileType", {
        group = augroup("UserTreesitter", { clear = true }),
        callback = function(ev)
          local lang = vim.treesitter.language.get_lang(ev.match)
          if not lang or not vim.treesitter.language.add(lang) then return end
          -- "comment" is injected into nearly every other language
          if not query_ok("comment") then vim.treesitter.query.set("comment", "highlights", "") end
          if query_ok(lang) then pcall(vim.treesitter.start, ev.buf, lang) end
        end,
      })
      -- Install missing parsers, once a file is open so launch isn't delayed
      autocmd("User", {
        pattern = "FilePost",
        once = true,
        callback = function() require("nvim-treesitter").install(parsers) end,
      })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter-context",
    event = "User FilePost",
    opts = { max_lines = 4, multiline_threshold = 2 },
  },
}
