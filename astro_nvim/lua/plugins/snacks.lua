local function find_files()
  local picker = Snacks.picker.files()
  if picker then picker:show() end
end

local line_numbers

return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          files = { hidden = true },
          grep = { hidden = true },
        },
      },
    },
  },
  {
    "AstroNvim/astrocore",
    opts = function(_, opts)
      local maps = opts.mappings
      maps.n["ff"] = { find_files, desc = "Find files" }
      maps.n["<Leader>ff"] = maps.n["ff"]
      maps.n["<Leader>n"] = { function() Snacks.notifier.show_history() end, desc = "Notification history" }
      maps.n["<Leader>e"] = { function() Snacks.explorer() end, desc = "File explorer" }
      maps.n["<Leader>bd"] = { function() Snacks.bufdelete() end, desc = "Delete buffer" }
      maps.n["<Leader>cR"] = { function() Snacks.rename.rename_file() end, desc = "Rename file" }
      maps.n["<Leader>gg"] = { function() Snacks.lazygit() end, desc = "Lazygit" }
      maps.n["<Leader>un"] = { function() Snacks.notifier.hide() end, desc = "Dismiss notifications" }
      maps.n["<Leader>z"] = { function() Snacks.zen() end, desc = "Toggle zen mode" }
      maps.n["<Leader>Z"] = { function() Snacks.zen.zoom() end, desc = "Toggle zoom" }
      maps.n["<Leader>."] = { function() Snacks.scratch() end, desc = "Toggle scratch buffer" }
      maps.n["<Leader>S"] = { function() Snacks.scratch.select() end, desc = "Select scratch buffer" }

      local browse = { function() Snacks.gitbrowse() end, desc = "Git browse" }
      maps.n["<Leader>gB"], maps.x["<Leader>gB"] = browse, browse
      maps.n["<Leader>N"] = {
        function()
          Snacks.win({
            file = vim.api.nvim_get_runtime_file("doc/news.txt", false)[1],
            width = 0.6,
            height = 0.6,
            wo = { spell = false, wrap = false, signcolumn = "yes", statuscolumn = " ", conceallevel = 3 },
          })
        end,
        desc = "Neovim news",
      }

      local terminal = { function() Snacks.terminal() end, desc = "Toggle terminal" }
      maps.n["<C-/>"], maps.n["<C-_>"] = terminal, terminal
      local next_reference = { function() Snacks.words.jump(vim.v.count1) end, desc = "Next reference" }
      local prev_reference = { function() Snacks.words.jump(-vim.v.count1) end, desc = "Previous reference" }
      maps.n["]]"], maps.t["]]"] = next_reference, next_reference
      maps.n["[["], maps.t["[["] = prev_reference, prev_reference

      local pickers = {
        ["fg"] = { "grep", "Live grep" },
        ["fb"] = { "buffers", "Find buffers" },
        ["fh"] = { "help", "Find help" },
        ["<Leader><Space>"] = { "smart", "Smart find files" },
        ["<Leader>,"] = { "buffers", "Find buffers" },
        ["<Leader>/"] = { "grep", "Grep" },
        ["<Leader>:"] = { "command_history", "Command history" },
        ["<Leader>gl"] = { "git_log", "Git log" },
        ["<Leader>gL"] = { "git_log_line", "Git log for line" },
        ["<Leader>gs"] = { "git_status", "Git status" },
        ["<Leader>gS"] = { "git_stash", "Git stash" },
        ["<Leader>gd"] = { "git_diff", "Git diff hunks" },
        ["<Leader>gf"] = { "git_log_file", "Git log for file" },
        ['<Leader>s"'] = { "registers", "Registers" },
        ["<Leader>s/"] = { "search_history", "Search history" },
        ["<Leader>sa"] = { "autocmds", "Autocommands" },
        ["<Leader>sb"] = { "lines", "Buffer lines" },
        ["<Leader>sB"] = { "grep_buffers", "Grep open buffers" },
        ["<Leader>sc"] = { "command_history", "Command history" },
        ["<Leader>sC"] = { "commands", "Commands" },
        ["<Leader>sd"] = { "diagnostics", "Diagnostics" },
        ["<Leader>sD"] = { "diagnostics_buffer", "Buffer diagnostics" },
        ["<Leader>sg"] = { "grep", "Grep" },
        ["<Leader>sh"] = { "help", "Help" },
        ["<Leader>sH"] = { "highlights", "Highlights" },
        ["<Leader>si"] = { "icons", "Icons" },
        ["<Leader>sj"] = { "jumps", "Jumps" },
        ["<Leader>sk"] = { "keymaps", "Keymaps" },
        ["<Leader>sl"] = { "loclist", "Location list" },
        ["<Leader>sm"] = { "marks", "Marks" },
        ["<Leader>sM"] = { "man", "Man pages" },
        ["<Leader>sp"] = { "lazy", "Plugin specs" },
        ["<Leader>sq"] = { "qflist", "Quickfix list" },
        ["<Leader>sR"] = { "resume", "Resume picker" },
        ["<Leader>ss"] = { "lsp_symbols", "Document symbols" },
        ["<Leader>sS"] = { "lsp_workspace_symbols", "Workspace symbols" },
        ["<Leader>su"] = { "undo", "Undo history" },
        ["<Leader>uC"] = { "colorschemes", "Colorschemes" },
        ["td"] = { "lsp_definitions", "Definition" },
        ["tD"] = { "lsp_declarations", "Declaration" },
        ["tr"] = { "lsp_references", "References" },
        ["ti"] = { "lsp_implementations", "Implementation" },
        ["tt"] = { "lsp_type_definitions", "Type definition" },
      }
      for key, picker in pairs(pickers) do
        local source, desc = picker[1], picker[2]
        maps.n[key] = { function() Snacks.picker[source]() end, desc = desc }
      end
      maps.n.tr.nowait = true

      local grep_word = { function() Snacks.picker.grep_word() end, desc = "Grep word or selection" }
      maps.n["<Leader>sw"], maps.x["<Leader>sw"] = grep_word, grep_word

      maps.n["<Leader>ub"] = {
        function() Snacks.toggle.option("background", { off = "light", on = "dark", name = "Dark background" }):toggle() end,
        desc = "Toggle dark background",
      }
      maps.n["<Leader>ud"] = { function() Snacks.toggle.diagnostics():toggle() end, desc = "Toggle diagnostics" }
      maps.n["<Leader>ug"] = { function() Snacks.toggle.indent():toggle() end, desc = "Toggle indent guides" }
      maps.n["<Leader>uD"] = { function() Snacks.toggle.dim():toggle() end, desc = "Toggle dimming" }
      maps.n["<Leader>uL"] = {
        function() Snacks.toggle.option("relativenumber", { name = "Relative number" }):toggle() end,
        desc = "Toggle relative numbers",
      }
      maps.n["<Leader>ul"] = {
        function()
          line_numbers = line_numbers or Snacks.toggle.line_number()
          line_numbers:toggle()
        end,
        desc = "Toggle line numbers",
      }
      maps.n["<Leader>uT"] = { function() Snacks.toggle.treesitter():toggle() end, desc = "Toggle Treesitter" }
      maps.n["<Leader>uc"] = {
        function()
          Snacks.toggle.option("conceallevel", {
            off = 0,
            on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2,
          }):toggle()
        end,
        desc = "Toggle concealment",
      }
    end,
  },
}
