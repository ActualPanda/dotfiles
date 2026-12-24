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
    vim.lsp.config("rust_analyzer", {
      settings = {
        ["rust-analyzer"] = {
          diagnostics = {
            disabled = { "inactive_code" },
          },
        },
      },
    })
    vim.lsp.config("zls", {})
    vim.lsp.enable("clangd")
    vim.lsp.enable("nil")
    vim.lsp.enable("rust_analyzer")
    vim.lsp.enable("zls")

    vim.diagnostic.config({
      virtual_text = false,
      virtual_lines = true,
      signs = true,
      underline = true,
      update_in_insert = false,
      severity_sort = true,
    })

    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Action" })
  end,
}
