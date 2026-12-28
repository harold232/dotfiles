local function active_ghostty_theme()
  local config_path = vim.fn.expand("~/.config/ghostty/config.ghostty")
  local f = io.open(config_path, "r")
  if not f then
    return ""
  end
  for line in f:lines() do
    local match = line:match('^%s*theme%s*=%s*"([^"]+)"') or line:match("^%s*theme%s*=%s*([^#%s]+)")
    if match then
      f:close()
      return match
    end
  end
  f:close()
  return ""
end

local use_solarized = active_ghostty_theme():lower():find("solarized", 1, true) ~= nil

return {
  {
    "craftzdog/solarized-osaka.nvim",
    lazy = not use_solarized,
    priority = 1000,
    config = function()
      require("solarized-osaka").setup({
        style = "vivid",
        transparent = true,
        styles = {
          sidebars = "transparent",
          floats = "transparent",
        },
        on_highlights = function(hl, c)
          hl["@keyword.import"] = { fg = c.violet }
          hl["@module"] = { fg = c.yellow }
          hl["@module.builtin"] = { fg = c.yellow }
          hl.Include = { fg = c.violet }
        end,
      })
      if use_solarized then
        vim.cmd.colorscheme("solarized-osaka")
      end
    end,
  },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = use_solarized,
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = "mocha",
        transparent_background = true,
        term_colors = true,
        color_overrides = {
          mocha = {
            rosewater = "#f7cad4",
            flamingo = "#f2b8c6",
            pink = "#f2b8c6",
            mauve = "#cbb8e6",
            red = "#f2b8c6",
            maroon = "#e8a5b6",
            peach = "#ead6a8",
            yellow = "#ead6a8",
            green = "#b8e0d2",
            teal = "#a8d5e5",
            sky = "#a8d5e5",
            sapphire = "#b6d0e2",
            blue = "#b6d0e2",
            lavender = "#cbb8e6",
            text = "#dcdbe6",
            subtext1 = "#c4c2d1",
            subtext0 = "#aba9bc",
            overlay2 = "#9391a6",
            overlay1 = "#7b7891",
            overlay0 = "#5c5a6e",
            surface2 = "#454454",
            surface1 = "#2c3040",
            surface0 = "#1f222c",
            base = "#13151a",
            mantle = "#101217",
            crust = "#0c0e12",
          },
        },
        custom_highlights = function(colors)
          return {
            NormalFloat = { bg = "NONE" },
            FloatBorder = { fg = colors.surface2, bg = "NONE" },
            NeoTreeNormal = { bg = "NONE" },
            NeoTreeNormalNC = { bg = "NONE" },
            SnacksPickerNormal = { bg = "NONE" },
            SnacksPickerBorder = { fg = colors.surface2, bg = "NONE" },
            SnacksPickerList = { bg = "NONE" },
            SnacksPickerInput = { bg = "NONE" },
            SnacksPickerPreview = { bg = "NONE" },
            WhichKeyFloat = { bg = "#13151a" },
            Pmenu = { bg = "#181b22", fg = colors.text },
            PmenuSel = { bg = "#2c3040", fg = colors.green, bold = true },
            WinSeparator = { fg = colors.surface1, bg = "NONE" },
            CursorLine = { bg = "#1c1f29" },
            Visual = { bg = "#2c3040" },
          }
        end,
      })
      if not use_solarized then
        vim.cmd.colorscheme("catppuccin")
      end
    end,
  },
}
