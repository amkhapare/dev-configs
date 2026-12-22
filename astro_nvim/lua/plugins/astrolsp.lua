---@type LazySpec
return {
  "AstroNvim/astrolsp",
  ---@type AstroLSPOpts
  opts = {
    mappings = {
      n = {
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
    },
  },
}
