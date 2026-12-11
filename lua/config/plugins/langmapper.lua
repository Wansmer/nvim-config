local DEV = false

return {
  "Wansmer/langmapper.nvim",
  enabled = true,
  lazy = false,
  dir = DEV and "~/projects/code/langmapper.nvim" or nil,
  dev = DEV,
  config = function()
    local lm = require("langmapper")
    lm.setup()
    lm.hack_get_keymap()

    --{{ While https://github.com/neovim/neovim/issues/42850 is not fix
    local cfg = require("langmapper.config")
    local ns = vim.api.nvim_create_namespace("ctrl_translate_handler")

    local en = cfg.config.default_layout
    local ru = cfg.config.layouts.ru.layout
    local function to_ctrl(char)
      return "<C-" .. char .. ">"
    end

    local ctrl_map = vim.iter(vim.split(en:gsub("%u", ""), "")):fold({}, function(acc, char)
      acc[
        to_ctrl(vim.fn.tr(char --[[@as string]], en, ru))
      ] = to_ctrl(char)
      return acc
    end)

    vim.on_key(function(_, typed)
      local key = ctrl_map[vim.fn.keytrans(typed)]
      if key then
        vim.api.nvim_feedkeys(vim.keycode(key), "mt", false)
        return ""
      end
    end, ns)
  end,
}
