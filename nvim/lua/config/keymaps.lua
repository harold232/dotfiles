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

-- Buffer navigation with Shift + H / L
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Previous buffer" })
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next buffer" })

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
