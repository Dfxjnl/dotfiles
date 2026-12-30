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
    -- use each file's existing indentation, so formatting on save doesn't reindent it
    "NMAC427/guess-indent.nvim",
    opts = {},
    config = function(_, opts)
      local guess_indent = require("guess-indent")
      local guess = guess_indent.guess_from_buffer
      -- aligned tables (e.g. clang-format's braced initializers) get detected as 1-space indents
      guess_indent.guess_from_buffer = function(bufnr)
        local indentation = guess(bufnr)
        return indentation ~= 1 and indentation or nil
      end
      guess_indent.setup(opts)
    end,
  },
  {
    -- tools that no LazyVim extra installs
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "clang-format",
        "gersemi",
        "prettier",
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        c = { "clang-format" },
        cmake = { "gersemi" },
        cpp = { "clang-format" },
      },
      formatters = {
        ["clang-format"] = {
          -- without a .clang-format, use the buffer's indentation instead of LLVM's 2 spaces
          prepend_args = function(_, ctx)
            local styles = { ".clang-format", "_clang-format" }
            if vim.fs.find(styles, { path = ctx.dirname, upward = true })[1] then
              return {}
            end
            return {
              ("--style={BasedOnStyle: LLVM, IndentWidth: %d, TabWidth: %d, AccessModifierOffset: %d, UseTab: %s}"):format(
                ctx.shiftwidth,
                ctx.shiftwidth,
                -ctx.shiftwidth,
                vim.bo[ctx.buf].expandtab and "Never" or "ForIndentation"
              ),
            }
          end,
        },
      },
    },
  },
  {
    "max397574/better-escape.nvim",
    config = true,
  },
}
