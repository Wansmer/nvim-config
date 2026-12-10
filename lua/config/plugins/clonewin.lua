local DEV = true

return {
  "Wansmer/clonewin.nvim",
  enabled = true,
  lazy = false,
  dev = DEV,
  cond = not vim.g.vscode,
  dir = DEV and "~/projects/code/clonewin.nvim/" or nil,
  config = function()
    require("clonewin.init").setup({
      mappings = {
        ["<C-h>"] = "<C-h>",
        ["<C-j>"] = "<C-j>",
        ["<C-k>"] = "<C-k>",
        ["<C-l>"] = "<C-l>",
        ["<C-;>"] = "<C-;>",
      },
    })
  end,
}
