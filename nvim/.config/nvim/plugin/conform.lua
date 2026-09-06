Config.later(function ()
  vim.pack.add({
    { src = "https://github.com/stevearc/conform.nvim" }
  })

  require("conform").setup({
    formatters = {
      injected = {
        options = {
          ignore_errors = true
        }
      }
    },
    formatters_by_ft = {
      markdown = { "mdformat" },
      json = { "jq" },
      nu = { "nufmt" }
    },
    format_on_save = {
      -- These options will be passed to conform.format()
      timeout_ms = 1500,
      lsp_format = "fallback"
    }
  })
end)
