---@type LazySpec
return {
  "AstroNvim/astrolsp",
  ---@type AstroLSPOpts
  opts = {
    mappings = {
      n = {
        ["<Leader>uL"] = false,
        ["<Leader>rn"] = { vim.lsp.buf.rename, desc = "Rename symbol", cond = "textDocument/rename" },
        ["<Leader>ac"] = { vim.lsp.buf.code_action, desc = "Code action", cond = "textDocument/codeAction" },
        ["<Leader>e"] = { vim.diagnostic.open_float, desc = "Show diagnostics" },
        ["<Leader>f"] = {
          function() vim.lsp.buf.format(vim.tbl_extend("force", require("astrolsp").format_opts, { async = true })) end,
          desc = "Format buffer",
          cond = "textDocument/formatting",
        },
        ["<Leader>th"] = {
          function() require("astrolsp.toggles").buffer_inlay_hints() end,
          desc = "Toggle inlay hints",
          cond = "textDocument/inlayHint",
        },
        K = {
          function()
            local diag = vim.diagnostic.get(0, { lnum = vim.fn.line(".") - 1 })
            if #diag > 0 then
              vim.diagnostic.open_float()
            else
              vim.lsp.buf.hover()
            end
          end,
          desc = "Hover or show diagnostics",
        },
      },
      x = {
        ["<Leader>ac"] = { vim.lsp.buf.code_action, desc = "Code action", cond = "textDocument/codeAction" },
      },
    },
  },
}
