return {
  "stevearc/conform.nvim",
  enabled = true,
  cond = not vim.g.vscode,
  config = function()
    local js_formatter = {
      -- "biome",
      "prettier",
    }
    local sql = {
      "sqlfluff",
      "sql_formatter",
      stop_after_first = true,
    }

    require("conform").setup({
      formatters_by_ft = {
        lua = { "stylua" },
        javascript = js_formatter,
        astro = js_formatter,
        javascriptreact = js_formatter,
        typescript = js_formatter,
        typescriptreact = js_formatter,
        svelte = js_formatter,
        vue = js_formatter,
        html = {
          -- "biome",
          "prettier",
        },
        xml = {
          "prettier",
        },
        json = {
          -- "biome",
          "prettier",
        },
        jsonc = {
          -- "biome",
          "prettier",
        },
        markdown = { "prettier", "inject" },
        toml = { "prettier" },
        sh = { "shfmt" },
        python = { "isort", "black" },
        mysql = sql,
        sql = sql,
        psql = sql,
        pgsql = sql,
      },
    })
  end,
}
