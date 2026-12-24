return {
  "neovim/nvim-lspconfig",
  config = function()
    vim.api.nvim_create_autocmd("LspAttach", {
      callback = function(ev)
        local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
        if client:supports_method("inlayHint/resolve") then
          vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
        end
        if client:supports_method("textDocument/completion") then
          vim.lsp.completion.enable(true, client.id, ev.buf, {})
        end
      end,
    })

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
          imports = {
            granularity = {
              group = "module",
            },
            prefix = "self",
          },
          cargo = {
            buildScripts = {
              enable = true,
            },
          },
          procMacro = {
            enable = true,
          },
          diagnostics = {
            disabled = { "inactive_code" },
          },
        },
      },
    })
    vim.lsp.config("wgsl_analyzer", {})
    vim.lsp.config("zls", {})
    vim.lsp.enable("clangd")
    vim.lsp.enable("nil")
    vim.lsp.enable("rust_analyzer")
    vim.lsp.enable("wgsl_analyzer")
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
