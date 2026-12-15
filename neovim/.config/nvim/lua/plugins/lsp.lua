return {
  "neovim/nvim-lspconfig",
  opts = function(_, opts)
    local clangd = opts.servers and opts.servers.clangd

    if not (clangd and clangd.cmd) then
      return
    end

    clangd.cmd = vim.tbl_filter(function(arg)
      return arg ~= "--function-arg-placeholders"
        and not vim.startswith(arg, "--function-arg-placeholders=")
    end, clangd.cmd)

    table.insert(clangd.cmd, "--log=error")
  end,
}
