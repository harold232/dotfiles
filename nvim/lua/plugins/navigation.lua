return {
  -- Sidebar file tree explorer
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    cmd = "Neotree",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    keys = {
      {
        "<leader>e",
        function()
          pcall(vim.cmd, "DBUIClose")
          vim.cmd("Neotree toggle")
        end,
        desc = "File explorer (Neo-tree)",
      },
    },
    init = function()
      -- If started with a directory (e.g. `nvim .`), automatically open Neo-tree on the left
      vim.api.nvim_create_autocmd("VimEnter", {
        desc = "Open Neo-tree automatically when entering directory",
        callback = function()
          if vim.fn.argc() == 1 and vim.fn.isdirectory(vim.fn.argv(0)) == 1 then
            vim.cmd("Neotree show")
          end
        end,
      })

      -- Clean up orphaned directory or empty [No Name] buffers when a real file is opened
      vim.api.nvim_create_autocmd("BufEnter", {
        desc = "Clean up startup directory or [No Name] buffer when a real file is opened",
        callback = function(args)
          if vim.bo[args.buf].buftype ~= "" or vim.api.nvim_buf_get_name(args.buf) == "" then
            return
          end
          vim.schedule(function()
            for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
              if bufnr ~= args.buf and vim.api.nvim_buf_is_valid(bufnr) then
                local name = vim.api.nvim_buf_get_name(bufnr)
                if (name ~= "" and vim.fn.isdirectory(name) == 1)
                  or (name == "" and not vim.bo[bufnr].modified and vim.bo[bufnr].buftype == "")
                then
                  vim.bo[bufnr].buflisted = false
                  if #vim.fn.win_findbuf(bufnr) == 0 then
                    pcall(vim.api.nvim_buf_delete, bufnr, { force = true })
                  end
                end
              end
            end
          end)
        end,
      })
    end,
    opts = {
      close_if_last_window = false,
      filesystem = {
        use_libuv_file_watcher = true,
        follow_current_file = { enabled = true },
        hijack_netrw_behavior = "disabled",
        filtered_items = {
          visible = true,
          hide_dotfiles = false,
          hide_gitignored = false,
        },
      },
      event_handlers = {
        {
          event = "file_opened",
          handler = function()
            -- Automatically clean up any orphaned empty [No Name] buffer
            vim.schedule(function()
              local current = vim.api.nvim_get_current_buf()
              for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
                if bufnr ~= current and vim.api.nvim_buf_is_valid(bufnr) then
                  local name = vim.api.nvim_buf_get_name(bufnr)
                  if (name ~= "" and vim.fn.isdirectory(name) == 1)
                    or (name == "" and not vim.bo[bufnr].modified and vim.bo[bufnr].buftype == "")
                  then
                    vim.bo[bufnr].buflisted = false
                    if #vim.fn.win_findbuf(bufnr) == 0 then
                      pcall(vim.api.nvim_buf_delete, bufnr, { force = true })
                    end
                  end
                end
              end
            end)
          end,
        },
      },
    },
  },
  -- Edit folders like buffers
  {
    "stevearc/oil.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
      { "-", "<cmd>Oil<cr>", desc = "Open parent directory (Oil)" },
    },
    opts = {
      view_options = { show_hidden = true },
    },
  },

  -- Quick file bookmarks
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local harpoon = require("harpoon")
      harpoon:setup()
      vim.keymap.set("n", "<leader>ha", function() harpoon:list():add() end, { desc = "Mark file (Harpoon)" })
      vim.keymap.set("n", "<leader>hh", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, { desc = "Harpoon quick menu" })
      vim.keymap.set("n", "<M-1>", function() harpoon:list():select(1) end, { desc = "Harpoon 1" })
      vim.keymap.set("n", "<M-2>", function() harpoon:list():select(2) end, { desc = "Harpoon 2" })
      vim.keymap.set("n", "<M-3>", function() harpoon:list():select(3) end, { desc = "Harpoon 3" })
      vim.keymap.set("n", "<M-4>", function() harpoon:list():select(4) end, { desc = "Harpoon 4" })
    end,
  },

  -- Global fuzzy finder for files and text
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    keys = {
      { "<leader><leader>", function() Snacks.picker.files() end, desc = "Find files" },
      { "<leader>fg", function() Snacks.picker.grep() end, desc = "Live grep (search project text)" },
      { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Open buffers" },
      { "<leader>fd", function() Snacks.picker.diagnostics() end, desc = "Diagnostics (Snacks)" },
      { "<leader>gs", function() Snacks.picker.git_diff() end, desc = "Git diff hunks (Snacks)" },
      { "<leader>gg", function() Snacks.lazygit() end, desc = "Lazygit" },
      { "]]", function() Snacks.words.jump(vim.v.count1) end, desc = "Next Reference", mode = { "n", "t" } },
      { "[[", function() Snacks.words.jump(-vim.v.count1) end, desc = "Prev Reference", mode = { "n", "t" } },
    },
    opts = function()
      local image_extensions = { "png", "jpg", "jpeg", "gif", "webp", "bmp", "ico", "svg", "tiff", "avif" }
      local image_set = {}
      for _, ext in ipairs(image_extensions) do
        image_set[ext] = true
      end

      local function open_or_system(picker, item, action)
        local target = item or picker:current()
        local path = target and Snacks.picker.util.path(target)
        if path and image_set[vim.fn.fnamemodify(path, ":e"):lower()] then
          picker:norm(function()
            picker:close()
            vim.ui.open(vim.fs.normalize(path))
          end)
          return
        end
        require("snacks.picker.actions").jump(picker, item, action)
      end

      return {
        indent = { enabled = true },
        words = { enabled = true },
        lazygit = { enabled = true },
        picker = {
          enabled = true,
          sources = {
            files = {
              hidden = true,
              ignored = true,
              exclude = { ".git", "node_modules", "target", "__pycache__" },
              confirm = open_or_system,
            },
            grep = {
              exclude = { ".git", "node_modules", "target", "__pycache__" },
            },
          },
        },
      }
    end,
  },

  -- Jump to any word on screen instantly
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    keys = {
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash jump" },
    },
    opts = {},
  },

  -- Floating terminal + Right side panel for AI CLI Agents
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    cmd = { "ToggleTerm", "ToggleTermToggleAll" },
    keys = {
      { "<F7>", "<cmd>ToggleTerm direction=float<cr>", mode = { "n", "t" }, desc = "Floating terminal (F7)" },
      { "<leader>ft", "<cmd>ToggleTerm direction=float<cr>", mode = { "n", "t" }, desc = "Floating terminal" },
    },
    config = function()
      require("toggleterm").setup({
        open_mapping = [[<F7>]],
        direction = "float",
        float_opts = { border = "rounded" },
      })

      vim.keymap.set({ "n", "t" }, "<leader>ft", "<cmd>ToggleTerm direction=float<cr>", { desc = "Floating terminal" })

      local Terminal = require("toggleterm.terminal").Terminal

      local ai_agent_panel = Terminal:new({
        direction = "vertical",
        count = 99,
        on_open = function()
          vim.cmd("vertical resize " .. math.floor(vim.o.columns * 0.40))
          vim.cmd("startinsert!")
        end,
      })

      vim.keymap.set({ "n", "t" }, "<leader>a", function()
        ai_agent_panel:toggle()
      end, { desc = "AI Agent side panel" })

      function _G.set_terminal_keymaps()
        local opts = { buffer = 0 }
        vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], opts)
        vim.keymap.set("t", "<C-q>", [[<C-\><C-n>]], opts)
        vim.keymap.set("t", "<C-h>", [[<C-\><C-n><C-w>h]], opts)
        vim.keymap.set("t", "<C-l>", [[<C-\><C-n><C-w>l]], opts)
      end

      vim.cmd("autocmd! TermOpen term://* lua set_terminal_keymaps()")
    end,
  },
}
