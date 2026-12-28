-- Quit lazygit and close its float first, so files open in the window behind it (or next to the
-- explorer, if that had focus)
local remote = 'nvim --server "$NVIM" '
local quit_lazygit = remote
  .. "--remote-expr \"[chansend(&channel, 'q'), execute('close'), "
  .. "execute(&filetype ==# 'snacks_picker_list' ? 'wincmd l' : '')]\" && "

return {
  {
    "folke/snacks.nvim",
    opts = {
      lazygit = {
        config = {
          os = {
            -- the nvim-remote preset opens files in new tabs
            edit = quit_lazygit .. remote .. "--remote {{filename}}",
            editAtLine = quit_lazygit
              .. remote
              .. "--remote {{filename}} && "
              .. remote
              .. '--remote-expr "cursor({{line}}, 1)"',
            openDirInEditor = quit_lazygit .. remote .. "--remote {{dir}}",
          },
        },
        win = {
          keys = {
            -- keep better-escape's jk from leaving terminal mode while navigating
            k = {
              "k",
              function()
                return "k"
              end,
              mode = "t",
              expr = true,
            },
          },
        },
      },
      -- show hidden files in snacks.explorer
      picker = {
        sources = {
          explorer = {
            hidden = true,
          },
          files = {
            hidden = true,
          },
          grep = {
            hidden = true,
          },
        },
      },
    },
  },
  {
    "max397574/better-escape.nvim",
    config = true,
  },
}
