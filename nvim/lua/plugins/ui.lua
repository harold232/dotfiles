return {
  -- Top buffer tabs for open files
  {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = "nvim-tree/nvim-web-devicons",
    opts = {
      options = {
        diagnostics = "nvim_lsp",
        separator_style = "thin",
        offsets = {
          { filetype = "neo-tree", text = "File Explorer", highlight = "Directory", separator = true },
          { filetype = "dbui", text = "Database", highlight = "Directory", separator = true },
        },
        custom_filter = function(buf_number)
          local ft = vim.bo[buf_number].filetype
          local name = vim.api.nvim_buf_get_name(buf_number)

          -- Filter out directory buffers (e.g. from `nvim .`)
          if name ~= "" and vim.fn.isdirectory(name) == 1 then
            return false
          end

          -- Don't show sidebars or output panels in tabs
          if ft == "neo-tree" or ft == "dbui" or ft == "dbout" or ft == "qf" or ft == "help" then
            return false
          end

          -- Don't clutter tabs with Dadbod UI auto-generated queries
          if name:match("[/\\]db_ui[/\\]") then
            return false
          end

          return true
        end,
      },
    },
  },

  -- Bottom statusline
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        theme = "catppuccin-nvim",
        component_separators = "|",
        section_separators = "",
      },
    },
  },

  -- Command line and minimalist notifications without animations
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = {
      "MunifTanjim/nui.nvim",
      {
        "rcarriga/nvim-notify",
        opts = {
          background_colour = "#13151a",
          stages = "static",
          timeout = 2500,
        },
      },
    },
    opts = {
      lsp = {
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"] = true,
        },
      },
      presets = {
        bottom_search = true,
        command_palette = true,
        long_message_to_split = true,
        inc_rename = true,
      },
    },
  },

  -- Interactive keymap guide on Space press
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      delay = 400,
    },
  },

  -- Session persistence per project folder
  {
    "folke/persistence.nvim",
    event = "BufReadPre",
    opts = {},
    keys = {
      { "<leader>qs", function() require("persistence").load() end, desc = "Restore project session" },
    },
  },
  
  -- Welcome dashboard when starting `nvim` without arguments
  {
    "goolord/alpha-nvim",
    event = "VimEnter",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local alpha = require("alpha")
      local dashboard = require("alpha.themes.dashboard")

      dashboard.section.header.val = {
        "                                                     ",
        "  ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗ ",
        "  ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║ ",
        "  ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║ ",
        "  ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║ ",
        "  ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║ ",
        "  ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝ ",
        "                    pastel_calm IDE                  ",
      }

      dashboard.section.buttons.val = {
        dashboard.button("f", "  Find file", "<cmd>lua Snacks.picker.files()<cr>"),
        dashboard.button("g", "  Find text in project", "<cmd>lua Snacks.picker.grep()<cr>"),
        dashboard.button("e", "  File explorer", "<cmd>Neotree toggle<cr>"),
        dashboard.button("s", "  Restore last session", "<cmd>lua require('persistence').load({ last = true })<cr>"),
        dashboard.button("c", "  Neovim configuration", "<cmd>e ~/.config/nvim/init.lua<cr>"),
        dashboard.button("q", "  Quit", "<cmd>qa<cr>"),
      }

      alpha.setup(dashboard.opts)
    end,
  },

  -- Inline CSS / Hex color highlighting
  {
    "brenoprata10/nvim-highlight-colors",
    event = "BufReadPost",
    opts = function()
      if vim.lsp.document_color and vim.lsp.document_color.enable then
        pcall(vim.lsp.document_color.enable, false)
      end
      return {
        render = "background",
        enable_hex = true,
        enable_short_hex = true,
        enable_rgb = true,
        enable_hsl = true,
        enable_hsl_without_function = true,
        enable_ansi = true,
        enable_var_usage = true,
        enable_tailwind = false,
      }
    end,
  },

  -- Highlight and search TODO/FIXME/HACK/NOTE comments
  {
    "folke/todo-comments.nvim",
    event = "BufReadPost",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>st", function() require("todo-comments.snacks").pick() end, desc = "Search TODOs" },
    },
    opts = {},
  },
}
