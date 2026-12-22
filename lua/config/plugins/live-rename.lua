return {
  "saecki/live-rename.nvim",
  dev = false,
  -- dir = "~/projects/code/hub/live-rename.nvim",
  enabled = true,
  cond = false,
  event = { "LspAttach" },
  config = function()
    require("live-rename").setup({
      keys = {
        cancel = {
          { "i", "<C-[>" },
          { "i", "<C-c>" },
        },
      },
    })
  end,
}
