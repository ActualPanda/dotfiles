return {
  "neovim/nvim-lspconfig",
  config = function()
    vim.lsp.config("clangd", {
      cmd = {
        "clangd",
        "--background-index",
        "--experimental-modules-support",
      },
    })
    vim.lsp.config("nil", {})
    vim.lsp.config("zls", {})
    vim.lsp.enable("clangd")
    vim.lsp.enable("nil")
    vim.lsp.enable("zls")
  end,
}
