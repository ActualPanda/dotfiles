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
    vim.lsp.enable("clangd")
    vim.lsp.enable("zls")
    vim.lsp.enable("nil")
  end,
}
