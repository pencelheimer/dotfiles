-- nvim-lspconfig only looks for `tlconfig.lua` to find the root, and the server
-- can't start without one. Fall back to the file's directory so that standalone
-- files work too.
return {
  root_dir = function(bufnr, on_dir)
    local file = vim.api.nvim_buf_get_name(bufnr)
    on_dir(vim.fs.root(bufnr, 'tlconfig.lua') or vim.fs.dirname(file))
  end,
}
