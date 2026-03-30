return {
  "folke/noice.nvim",
  event = "VeryLazy",
  dependencies = {
    "MunifTanjim/nui.nvim",
    "rcarriga/nvim-notify", -- Recommended for the "notify" views you used
  },
  opts = {
    lsp = {
      override = {
        ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
        ["vim.lsp.util.stylize_markdown"] = true,
      },
      hover = {
        enabled = true,
        silent = true,
        view = "hover",
        opts = {
          border = {
            style = "rounded",
          },
        },
      },
      signature = {
        enabled = true,
        auto_open = {
          enabled = true,
          trigger = true,
        },
      },
    },

    -- Command line UI
    cmdline = {
      view = "cmdline_popup",
      format = {
        cmdline = { icon = "❯" },
        search_down = { icon = "🔎 ⌄" },
        search_up = { icon = "🔎 ⌃" },
      },
    },

    -- Messages
    messages = {
      enabled = true,
      view = "mini",
      view_error = "notify",
      view_warn = "notify",
    },

    -- Popup menu (completion UI)
    popupmenu = {
      enabled = true,
      backend = "nui",
    },

    -- Presets
    presets = {
      bottom_search = false,
      command_palette = true,
      long_message_to_split = true,
      inc_rename = false,
      lsp_doc_border = true,
    },

    -- Routes
    routes = {
      {
        filter = {
          event = "msg_show",
          find = "written",
        },
        opts = { skip = true },
      },
    },

    -- Views styling
    views = {
      cmdline_popup = {
        position = {
          row = "40%",
          col = "50%",
        },
        size = {
          width = 50,
        },
        border = {
          style = "rounded",
          padding = { 0, 1 },
        },
        win_options = {
          winhighlight = "NormalFloat:NormalFloat,FloatBorder:FloatBorder",
        },
      },
      popupmenu = {
        relative = "editor",
        position = {
          row = "50%",
          col = "50%",
        },
        size = {
          width = 60,
          height = 10,
        },
        border = {
          style = "rounded",
        },
      },
    },
  },
}
