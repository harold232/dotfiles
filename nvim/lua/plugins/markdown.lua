return {
  -- In-buffer image rendering for Markdown
  {
    "3rd/image.nvim",
    build = false,
    ft = { "markdown" },
    opts = {
      backend = "kitty", -- Ghostty, Kitty, and WezTerm support the Kitty graphics protocol
      processor = "magick_cli",
      integrations = {
        markdown = {
          enabled = true,
          clear_in_insert_mode = false,
          only_render_image_at_cursor = true, -- Resource optimization: only render image under cursor
          filetypes = { "markdown" },
        },
      },
      max_height_window_percentage = 40,
    },
  },

  -- Markdown visual rendering (tables, headers, callouts)
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    opts = {},
  },
}
