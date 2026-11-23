vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opt = vim.opt

-- Appearance and line numbers
opt.number = true
opt.relativenumber = false
opt.cursorline = true
opt.termguicolors = true
opt.signcolumn = "yes"
opt.scrolloff = 8

-- IDE-like behavior
opt.clipboard = "unnamedplus"
opt.mouse = "a"
opt.ignorecase = true
opt.smartcase = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.splitright = true
opt.splitbelow = true
opt.updatetime = 250
opt.undofile = true -- Persistent undo history across editor restarts

-- Auto-reload when files change on disk (e.g. via AI CLI agents)
opt.autoread = true
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold" }, {
  command = "if mode() != 'c' | checktime | endif",
})

-- Neovim 0.12+ Treesitter compatibility patch for query predicate captures
-- Neovim 0.12 changed match captures from TSNode to TSNode[], breaking plugins expecting single TSNode
do
  local orig_get_node_text = vim.treesitter.get_node_text
  vim.treesitter.get_node_text = function(node, source, opts)
    if type(node) == "table" and not (node.range or node.type) then
      node = node[#node] or node[1]
    end
    if not node then return "" end
    return orig_get_node_text(node, source, opts)
  end

  local orig_get_range = vim.treesitter.get_range
  if orig_get_range then
    vim.treesitter.get_range = function(node, source, metadata)
      if type(node) == "table" and not (node.range or node.type) then
        node = node[#node] or node[1]
      end
      if not node then return { 0, 0, 0, 0 } end
      return orig_get_range(node, source, metadata)
    end
  end
end
