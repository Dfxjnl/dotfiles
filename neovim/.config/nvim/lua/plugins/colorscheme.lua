return {
  { "folke/tokyonight.nvim", enabled = false },
  {
    "catppuccin/nvim",
    opts = {
      lsp_styles = {
        underlines = {
          errors = { "underline" },
          hints = { "underline" },
          warnings = { "underline" },
          information = { "underline" },
        },
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin-mocha",
    },
  },
}
