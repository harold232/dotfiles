return {
  -- Project-wide diagnostics panel
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics panel (Trouble)" },
    },
    opts = {},
  },

  -- Live symbol renaming with preview
  {
    "smjonas/inc-rename.nvim",
    keys = {
      {
        "<leader>rn",
        function()
          return ":IncRename " .. vim.fn.expand("<cword>")
        end,
        expr = true,
        desc = "Live rename symbol",
      },
    },
    opts = {},
  },

  -- Function and variable extraction
  {
    "ThePrimeagen/refactoring.nvim",
    dependencies = { "nvim-lua/plenary.nvim", "nvim-treesitter/nvim-treesitter" },
    keys = {
      { "<leader>re", function() require("refactoring").refactor("Extract Function") end, mode = "x", desc = "Extract function" },
      { "<leader>rv", function() require("refactoring").refactor("Extract Variable") end, mode = "x", desc = "Extract variable" },
    },
    opts = {},
  },

  -- Visual debugger with breakpoints and execution stepping
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
    },
    keys = {
      { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Toggle Breakpoint" },
      { "<leader>dc", function() require("dap").continue() end, desc = "Start/Continue Debug" },
      { "<leader>do", function() require("dap").step_over() end, desc = "Step Over" },
      { "<leader>di", function() require("dap").step_into() end, desc = "Step Into" },
      { "<leader>dO", function() require("dap").step_out() end, desc = "Step Out" },
      { "<leader>dq", function() require("dap").terminate() end, desc = "Terminate Debug" },
      { "<leader>du", function() require("dapui").toggle() end, desc = "Debug UI" },
    },
    config = function()
      local dap, dapui = require("dap"), require("dapui")
      dapui.setup()
      dap.listeners.after.event_initialized["dapui_config"] = function() dapui.open() end
      dap.listeners.before.event_terminated["dapui_config"] = function() dapui.close() end
      dap.listeners.before.event_exited["dapui_config"] = function() dapui.close() end
    end,
  },

  -- Unit test runner with Java/JUnit adapter
  {
    "nvim-neotest/neotest",
    dependencies = {
      "nvim-neotest/nvim-nio",
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
      "rcasia/neotest-java",
    },
    keys = {
      { "<leader>tt", function() require("neotest").run.run() end, desc = "Run nearest test" },
      { "<leader>tf", function() require("neotest").run.run(vim.fn.expand("%")) end, desc = "Run test file" },
      { "<leader>ts", function() require("neotest").summary.toggle() end, desc = "Test summary panel" },
      { "<leader>to", function() require("neotest").output.open({ enter = true }) end, desc = "Test output popup" },
    },
    config = function()
      local neotest = require("neotest")
      local adapters = {}
      local ok_java, neotest_java = pcall(require, "neotest-java")
      if ok_java then
        table.insert(adapters, neotest_java({ ignore_wrapper = false }))
      end
      neotest.setup({
        adapters = adapters,
      })
    end,
  },

  -- Integrated HTTP client (.http)
  {
    "mistweaverco/kulala.nvim",
    ft = { "http", "rest" },
    keys = {
      { "<leader>Rs", function() require("kulala").run() end, desc = "Send HTTP request" },
    },
    opts = {},
  },

  -- Git signs in gutter and inline blame
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      current_line_blame = true,
      current_line_blame_opts = { delay = 600 },
    },
  },

  -- Git branch and merge conflict diff viewer
  {
    "sindrets/diffview.nvim",
    keys = {
      { "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Open Diffview Git" },
      { "<leader>gD", "<cmd>DiffviewClose<cr>", desc = "Close Diffview Git" },
    },
    opts = {},
  },

  -- Database management inside Neovim (DBeaver alternative)
  {
    "kristijanhusak/vim-dadbod-ui",
    dependencies = {
      { "tpope/vim-dadbod", lazy = true },
      { "kristijanhusak/vim-dadbod-completion", ft = { "sql", "mysql", "plsql" }, lazy = true },
    },
    cmd = {
      "DBUI",
      "DBUIToggle",
      "DBUIAddConnection",
      "DBUIFindBuffer",
    },
    init = function()
      vim.g.db_ui_use_nerd_fonts = 1
      vim.g.db_ui_show_database_icon = 1
      vim.g.db_ui_winwidth = 34
      vim.g.db_ui_auto_execute_table_helpers = 1
      vim.g.db_ui_save_location = vim.fn.stdpath("data") .. "/db_ui"

      -- Prevent database query scratch files from polluting buffer list
      vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile", "BufEnter" }, {
        pattern = "*",
        callback = function(args)
          local name = vim.api.nvim_buf_get_name(args.buf)
          if name:match("[/\\]db_ui[/\\]") or vim.bo[args.buf].filetype == "dbout" or vim.bo[args.buf].filetype == "dbui" then
            vim.bo[args.buf].buflisted = false
          end
        end,
      })
    end,
    keys = {
      {
        "<leader>D",
        function()
          pcall(vim.cmd, "Neotree close")
          vim.cmd("DBUIToggle")
        end,
        desc = "Toggle Database UI (Dadbod)",
      },
      { "<leader>Df", "<cmd>DBUIFindBuffer<cr>", desc = "Find DB Buffer" },
    },
  },
}
