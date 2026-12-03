-- One Dark / One Light (wie Ghostty, Zed, T3 Code), folgt dem macOS-Darkmode
local light = vim.fn.has("mac") == 1
  and vim.trim(vim.fn.system({ "defaults", "read", "-g", "AppleInterfaceStyle" })) ~= "Dark"

-- Startwert setzen, damit beim Öffnen nichts flackert
vim.o.background = light and "light" or "dark"

return {
  {
    -- lokal geklont (kein Download durch lazy)
    dir = vim.fn.stdpath("data") .. "/site/pack/themes/start/vim-one",
    name = "vim-one",
    lazy = false,
    priority = 1000,
  },
  {
    -- Fragt periodisch den System-Darkmode ab und setzt 'background' live um
    "f-person/auto-dark-mode.nvim",
    lazy = false,
    opts = {
      update_interval = 2000,
      set_dark_mode = function()
        vim.api.nvim_set_option_value("background", "dark", {})
      end,
      set_light_mode = function()
        vim.api.nvim_set_option_value("background", "light", {})
      end,
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "one",
    },
  },
}
