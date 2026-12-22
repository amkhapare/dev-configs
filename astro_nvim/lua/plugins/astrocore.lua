local diffopt = "internal,filler,closeoff,indent-heuristic,algorithm:histogram,linematch:60"
if vim.fn.has("nvim-0.12") == 1 then diffopt = diffopt .. ",inline:char" end

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    features = {
      large_buf = { size = 1024 * 256, lines = 10000 },
      autopairs = true,
      cmp = true,
      highlighturl = true,
      notifications = true,
    },
    diagnostics = {
      float = { border = "rounded", source = true },
    },
    options = {
      opt = {
        relativenumber = true,
        number = true,
        spell = false,
        signcolumn = "yes",
        wrap = false,
        diffopt = diffopt,
      },
    },
  },
}
