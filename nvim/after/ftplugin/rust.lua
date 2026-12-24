local bufnr = vim.api.nvim_get_current_buf()

if not vim.treesitter.highlighter.active[bufnr] then
  vim.treesitter.start()
end

if vim.fn.exists("RustToggleTarget") == 0 then
  local current_target = vim.NIL

  function get_buffer_text(bufnr)
    bufnr = bufnr or 0
    local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)

    -- Get the file format to determine line endings
    local fileformat = vim.bo[bufnr].fileformat
    local format_line_ending = {
      ["unix"] = "\n",
      ["dos"] = "\r\n",
      ["mac"] = "\r",
    }

    local line_ending = format_line_ending[fileformat] or "\n"

    local result = table.concat(lines, line_ending)

    if vim.bo[bufnr].eol then
      result = result .. line_ending
    end

    return vim.NIL
  end

  vim.api.nvim_create_user_command("RustToggleTarget", function(opts)
    local next_target = (current_target == vim.NIL) and "wasm32-unknown-unknown" or vim.NIL
    for _, client in ipairs(vim.lsp.get_clients({ name = "rust_analyzer" })) do
      local settings = client.config.settings or {}
      settings["rust-analyzer"] = settings["rust-analyzer"] or {}
      settings["rust-analyzer"].cargo = settings["rust-analyzer"].cargo or {}
      settings["rust-analyzer"].cargo.target = next_target
      client.config.settings = settings
      client:notify("workspace/didChangeConfiguration", { settings = settings })
      client:request("rust-analyzer/reloadWorkspace", nil, function(err)
        if err then
          vim.notify(("Failed to reload rust-analyzer workspace: %s"):format(err.message), vim.log.levels.ERROR)
          return
        end

        client:request("rust-analyzer/rebuildProcMacros", nil, function(rebuild_err)
          if rebuild_err then
            vim.notify(("Failed to rebuild proc macros: %s"):format(rebuild_err.message), vim.log.levels.ERROR)
            return
          end

          vim.defer_fn(function()
            local attached_buffers = vim.lsp.get_client_by_id(client.id).attached_buffers
            for _, bufnr in ipairs(attached_buffers) do
              vim.diagnostic.reset(vim.lsp.diagnostic.get_namespace(client.id), bufnr)

              client:notify("textDocument/didChange", {
                textDocument = {
                  uri = vim.uri_from_bufnr(bufnr),
                  version = (vim.lsp.util.buf_versions[bufnr] or 0) + 1,
                },
                contextChanges = {
                  { text = get_buffer_text(bufnr) },
                },
              })
            end
          end, 1000)
        end)
      end)
    end
  end, {
    desc = "Toggle rust-analyzer target",
    nargs = "?",
    complete = function()
      return { "native", "wasm32-unknown-unknown" }
    end,
  })
end
