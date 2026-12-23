return {
  "lewis6991/gitsigns.nvim",
  opts = function(_, opts)
    opts.signs = {
      add = { text = "┃" },
      change = { text = "┃" },
      delete = { text = "_" },
      topdelete = { text = "‾" },
      changedelete = { text = "~" },
      untracked = { text = "┆" },
    }
    local on_attach = opts.on_attach
    opts.on_attach = function(bufnr)
      if on_attach then
        on_attach(bufnr)
        vim.keymap.del("n", "<Leader>gL", { buffer = bufnr })
        vim.keymap.del("n", "<Leader>gs", { buffer = bufnr })
      end
      local gitsigns = require("gitsigns")
      vim.keymap.set("n", "<Leader>b", gitsigns.toggle_current_line_blame, {
        buffer = bufnr,
        desc = "Toggle Git line blame",
      })
      vim.keymap.set("n", "<Leader>hb", function() gitsigns.blame_line({ full = true }) end, {
        buffer = bufnr,
        desc = "View full Git blame",
      })
    end
  end,
}
