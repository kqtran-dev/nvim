return {
  'saghen/blink.cmp',
  dependencies = { 'fang2hou/blink-copilot' },
  event = "InsertEnter",
  version = '*',
  opts = {
    signature = { 
      enabled = true,
      trigger = {
        enabled = true,
        show_on_keyword = true,
        show_on_insert = true,
      },
    },
    completion = {
      menu = {
        border = 'rounded',
        draw = {
          align_to = 'cursor',
          columns = {
            { "kind_icon", }, { "label", "label_description", gap = 1, "kind" },
          },
          gap = 1,
          padding = 1,
          treesitter = {
            'lsp'
          },
        },
        enabled = true,
        winblend = 0,
        winhighlight = 'Normal:BlinkCmpMenu,FloatBorder:BlinkCmpMenuBorder,CursorLine:BlinkCmpMenuSelection,Search:None',
        scrollbar = true,
      },
      ghost_text = {
        enabled = true
      },
    },
    keymap = {
      preset = 'super-tab',
    },
    appearance = {
      highlight_ns = vim.api.nvim_create_namespace('blink_cmp'),
      use_nvim_cmp_as_default = false,
      nerd_font_variant = 'mono',
      kind_icons = {
        Copilot = "",
        Text = '󰉿',
        Method = '󰊕',
        Function = '󰊕',
        Constructor = '󰒓',
        Field = '󰜢',
        Variable = '󰆦',
        Property = '󰖷',
        Class = '󱡠',
        Interface = '󱡠',
        Struct = '󱡠',
        Module = '󰅩',
        Unit = '󰪚',
        Value = '󰦨',
        Enum = '󰦨',
        EnumMember = '󰦨',
        Keyword = '󰻾',
        Constant = '󰏿',
        Snippet = '󱄽',
        Color = '󰏘',
        File = '󰈔',
        Reference = '󰬲',
        Folder = '󰉋',
        Event = '󱐋',
        Operator = '󰪚',
        TypeParameter = '󰬛',
      },
    },

    -- Default list of enabled providers defined so that you can extend it
    -- elsewhere in your config, without redefining it, due to `opts_extend`
    sources = {
      default = { 
        'lsp', 
        'path', 
        -- 'snippets', 
        -- 'cmdline', 
        -- removing this because for some reason the autocompletions show at the top of the file and it is very annoying
        'buffer', 
        'copilot'},
      providers = {
        copilot = {
          enabled = true,
          name = "copilot",
          module = "blink-copilot",
          score_offset = 100,
          async = true,
          opts = {
            max_completions = 3,
          }
        }
      }
    },
    cmdline = { enabled = false },
  },
  opts_extend = { "sources.default" } 
}
