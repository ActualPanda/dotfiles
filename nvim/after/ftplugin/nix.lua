if not vim.treesitter.highlighter.active[vim.api.nvim_get_current_buf()] then
  vim.treesitter.start()
end
