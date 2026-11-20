return {
  {
    "shaunsingh/nord.nvim",
    config = function()
      vim.g.nord_contrast = true -- más contraste entre splits/sidebar
      vim.g.nord_borders = true -- bordes visibles entre ventanas
      vim.g.nord_disable_background = true -- pon "true" si luego quieres fondo transparente
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "nord",
    },
  },
}
