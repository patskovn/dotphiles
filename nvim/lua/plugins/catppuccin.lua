return {
  "catppuccin/nvim",
  name = "catppuccin",
  priority = 1000,
  config = function()
    -- Neovim sets 'background' from the terminal's colours, at startup and whenever the
    -- terminal switches between light and dark. "auto" makes the flavour follow it.
    require("catppuccin").setup({
      flavour = "auto",
      background = { light = "latte", dark = "frappe" },
      highlight_overrides = {
        latte = function()
          return { LspErrorLine = { bg = "#EEE0E5" } }
        end,
        frappe = function()
          return { LspErrorLine = { bg = "#543749" } }
        end,
      },
    })
    vim.cmd.colorscheme("catppuccin")
  end,
}
