return {
  "github/copilot.vim",
  lazy = false,
  init = function()
    vim.g.copilot_no_maps = true
    vim.g.copilot_proxy = vim.fn.getenv("PROXY")

    local map = vim.keymap.set
    local opts = { expr = true, replace_keycodes = false, silent = true }
    map("i", "<C-g>", 'copilot#Accept("<CR>")', opts)
    map("i", "<C-.>", "copilot#Next()", opts)
    map("i", "<C-,>", "copilot#Previous()", opts)
    map("i", "<C-j>", "copilot#AcceptWord()", opts)
    map("i", "<C-l>", "copilot#AcceptLine()", opts)
    map("i", "<C-/>", "copilot#Suggest()", opts)
    map("i", "<C-\\>", "copilot#Dismiss()", opts)
  end,
}
