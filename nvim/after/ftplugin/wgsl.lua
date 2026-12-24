local bufnr = vim.api.nvim_get_current_buf()

if not vim.treesitter.highlighter.active[bufnr] then
  vim.treesitter.start()
end
