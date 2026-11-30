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

      -- Clean up orphaned empty [No Name] buffer created by netrw hijack when a real file is opened
      vim.api.nvim_create_autocmd("BufEnter", {
        desc = "Clean up startup [No Name] buffer when a real file is opened",
        callback = function(args)
          if vim.bo[args.buf].buftype ~= "" or vim.api.nvim_buf_get_name(args.buf) == "" then
            return
          end
          vim.schedule(function()
            for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
              if bufnr ~= args.buf
                and vim.api.nvim_buf_is_valid(bufnr)
                and vim.api.nvim_buf_is_loaded(bufnr)
                and vim.api.nvim_buf_get_name(bufnr) == ""
                and not vim.bo[bufnr].modified
                and vim.bo[bufnr].buftype == ""
              then
                local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
                if #lines <= 1 and (lines[1] == "" or lines[1] == nil) then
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
        hijack_netrw_behavior = "open_default",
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
            -- Automatically clean up any orphaned empty [No Name] buffer created by netrw hijack
            vim.schedule(function()
              local current = vim.api.nvim_get_current_buf()
              for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
                if bufnr ~= current
                  and vim.api.nvim_buf_is_valid(bufnr)
                  and vim.api.nvim_buf_is_loaded(bufnr)
                  and vim.api.nvim_buf_get_name(bufnr) == ""
                  and not vim.bo[bufnr].modified
                  and vim.bo[bufnr].buftype == ""
                then
                  local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
                  if #lines <= 1 and (lines[1] == "" or lines[1] == nil) then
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
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader><leader>", "<cmd>Telescope find_files<cr>", desc = "Find files" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live grep (search project text)" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Open buffers" },
    },
    opts = function()
      local actions = require("telescope.actions")
      local action_state = require("telescope.actions.state")

      local image_extensions = { "png", "jpg", "jpeg", "gif", "webp", "bmp", "ico", "svg", "tiff", "avif" }

      local function open_or_system(prompt_bufnr)
        local entry = action_state.get_selected_entry()
        if not entry then
          actions.select_default(prompt_bufnr)
          return
        end
        local raw_path = entry.path or entry.filename or entry.value or entry[1]
        if raw_path then
          local ext = vim.fn.fnamemodify(raw_path, ":e"):lower()
          if vim.tbl_contains(image_extensions, ext) then
            actions.close(prompt_bufnr)
            local full_path = entry.cwd and vim.fs.normalize(vim.fs.joinpath(entry.cwd, raw_path))
              or vim.fs.normalize(vim.fn.fnamemodify(raw_path, ":p"))
            vim.ui.open(full_path)
            return
          end
        end
        actions.select_default(prompt_bufnr)
      end

      return {
        defaults = {
          file_ignore_patterns = { "node_modules", ".git/", "target/", "__pycache__" },
          mappings = {
            i = {
              ["<CR>"] = open_or_system,
            },
            n = {
              ["<CR>"] = open_or_system,
            },
          },
          preview = {
            mime_hook = function(filepath, bufnr, opts)
              local ext = vim.fn.fnamemodify(filepath, ":e"):lower()
              if vim.tbl_contains(image_extensions, ext) then
                local filename = vim.fs.basename(filepath)
                local size_bytes = vim.fn.getfsize(filepath)
                local size_str = size_bytes > 0 and (
                  size_bytes > 1024 * 1024
                      and string.format("%.2f MB", size_bytes / (1024 * 1024))
                    or string.format("%.1f KB", size_bytes / 1024)
                ) or "Unknown size"

                local lines = {
                  "",
                  "  Image: " .. filename,
                  "  Type:  " .. ext:upper(),
                  "  Size:  " .. size_str,
                  "",
                  "  ───────────────────────────────────────────",
                  "  Press <Enter> to open in system viewer",
                  "  ───────────────────────────────────────────",
                }
                vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, lines)
              else
                require("telescope.previewers.utils").set_preview_message(
                  bufnr,
                  opts.winid,
                  "Binary cannot be previewed"
                )
              end
            end,
          },
        },
        pickers = {
          find_files = {
            find_command = {
              "rg",
              "--files",
              "--hidden",
              "--no-ignore",
              "-g",
              "!.git/*",
              "-g",
              "!node_modules/*",
              "-g",
              "!target/*",
              "-g",
              "!__pycache__/*",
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
