local map = vim.keymap.set

-- Save file with Ctrl+S
map({ "n", "i", "v" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save file" })

-- Clear search highlight with Escape
map("n", "<Esc>", "<cmd>nohlsearch<cr>")

-- Window navigation with Ctrl + h/j/k/l
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })

-- Toggle maximize / zoom current window split (true 100% full-screen zoom)
local function toggle_maximize_split()
  if vim.t.zoom_tab then
    pcall(vim.cmd, "tabclose")
  else
    pcall(vim.cmd, "tab split")
    vim.t.zoom_tab = true
  end
end

map("n", "<leader>z", toggle_maximize_split, { desc = "Toggle zoom window split (Full Screen)" })
map("n", "<leader>wm", toggle_maximize_split, { desc = "Toggle zoom window split (Full Screen)" })

-- Half-page scrolling with centered cursor
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll down half page and center" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll up half page and center" })

-- Buffer navigation with Shift + H / L (matches visual order in bufferline)
map("n", "<S-h>", function()
  local ok = pcall(vim.cmd, "BufferLineCyclePrev")
  if not ok then vim.cmd("bprevious") end
end, { desc = "Previous buffer" })

map("n", "<S-l>", function()
  local ok = pcall(vim.cmd, "BufferLineCycleNext")
  if not ok then vim.cmd("bnext") end
end, { desc = "Next buffer" })

-- Close current buffer without closing window split
local function close_current_buffer()
  local bufnr = vim.api.nvim_get_current_buf()
  if vim.bo[bufnr].modified then
    local choice = vim.fn.confirm("Save changes before closing?", "&Yes\n&No\n&Cancel", 1)
    if choice == 1 then
      vim.cmd("silent! write")
    elseif choice == 3 or choice == 0 then
      return
    end
  end

  local ok_cycle = pcall(vim.cmd, "BufferLineCyclePrev")
  if not ok_cycle then
    vim.cmd("bprevious")
  end

  if vim.api.nvim_get_current_buf() == bufnr then
    vim.cmd("enew")
  end

  pcall(vim.api.nvim_buf_delete, bufnr, { force = true })
end

map("n", "<leader>bd", close_current_buffer, { desc = "Close buffer (keep layout)" })
map("n", "<leader>x", close_current_buffer, { desc = "Close buffer (keep layout)" })

-- Open URL or file under cursor with gx (resolves relative paths to current buffer)
map("n", "gx", function()
  local cfile = vim.fn.expand("<cfile>")
  if not cfile or cfile == "" then return end

  -- If it's a web URL, open directly
  if cfile:match("^https?://") or cfile:match("^www%.") then
    vim.ui.open(cfile)
    return
  end

  -- If it's a relative path, check if it exists relative to the current buffer directory
  local buf_name = vim.api.nvim_buf_get_name(0)
  if buf_name ~= "" then
    local buf_dir = vim.fs.dirname(buf_name)
    local local_file = vim.fs.normalize(buf_dir .. "/" .. cfile)
    if vim.uv.fs_stat(local_file) then
      vim.ui.open(local_file)
      return
    end
  end

  -- Fallback to default Neovim open
  vim.ui.open(cfile)
end, { desc = "Open link or file under cursor" })

-- Paste from yank register ("0) so deletes don't overwrite copied text
map({ "n", "v" }, "<leader>p", '"0p', { desc = "Paste last yank (register 0)" })
map("n", "<leader>P", '"0P', { desc = "Paste last yank before cursor" })

-- Copy relative file path with line number (for AI agents / chats)
map("n", "<leader>yf", function()
  local path = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ":.")
  if path == "" then
    vim.notify("Buffer has no file path", vim.log.levels.WARN)
    return
  end
  local line = vim.api.nvim_win_get_cursor(0)[1]
  local text = string.format("%s:%d", path, line)
  vim.fn.setreg("+", text)
  vim.fn.setreg('"', text)
  vim.notify("Copied: " .. text)
end, { desc = "Yank relative path with line" })

-- Copy visual selection as a Markdown code block with file path
map("x", "<leader>cc", function()
  local start_pos = vim.fn.getpos("v")
  local end_pos = vim.fn.getpos(".")
  local start_line = math.min(start_pos[2], end_pos[2])
  local end_line = math.max(start_pos[2], end_pos[2])
  local lines = vim.api.nvim_buf_get_lines(0, start_line - 1, end_line, false)
  local path = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ":.")
  if path == "" then path = "[No Name]" end
  local ft = vim.bo.filetype or ""
  local block = string.format("%s (L%d-L%d)\n```%s\n%s\n```", path, start_line, end_line, ft, table.concat(lines, "\n"))
  vim.fn.setreg("+", block)
  vim.fn.setreg('"', block)
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "nx", false)
  vim.notify(string.format("Copied codeblock (%s:%d-%d)", path, start_line, end_line))
end, { desc = "Copy selection as Markdown codeblock" })
