return {
  "nvim-neo-tree/neo-tree.nvim",
  keys = {
    { "<C-e>", "<Cmd>Neotree toggle<CR>", desc = "Toggle Neo-tree" },
    { "<Leader>r", "<Cmd>Neotree reveal<CR>", desc = "Reveal current file" },
    { "-", "<Cmd>Neotree filesystem current dir=%:p:h<CR>", desc = "Open parent directory" },
  },
  opts = {
    filesystem = {
      filtered_items = {
        visible = true,
        hide_dotfiles = false,
        hide_gitignored = false,
      },
    },
  },
}
