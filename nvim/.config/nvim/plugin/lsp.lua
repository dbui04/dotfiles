Config.now_if_args(function ()
  vim.pack.add({
    "https://github.com/neovim/nvim-lspconfig"
  })

  -- C/C++
  vim.lsp.config("clangd", {
    cmd = {
      "clangd",
      "--query-driver=/opt/homebrew/opt/avr-gcc@*/bin/avr-g++"
    }
  })
  vim.lsp.enable("clangd")

  -- Python
  vim.lsp.enable({ "ty", "ruff" })

  -- Rust
  vim.lsp.enable("rust_analyzer")

  -- Bash
  vim.lsp.enable("bashls")

  -- Lua
  vim.lsp.config("emmylua_ls", {
    settings = {
      emmylua = {
        runtime = { version = "LuaJIT" },
        workspace = {
          library = vim.api.nvim_get_runtime_file("lua", true)
        }
      }
    }
  })
  vim.lsp.enable("emmylua_ls")

  -- TOML
  vim.lsp.enable("tombi")

  -- YAML
  vim.lsp.enable("yamlls")

  -- nu
  vim.lsp.enable("nushell")

  -- Typst
  vim.lsp.enable("tinymist")
  vim.keymap.set("n", "<leader>tp", function ()
    local client = vim.lsp.get_clients({
      name = "tinymist",
      bufnr = 0
    })[1]

    if client then
      client:exec_cmd({
        command = "tinymist.startDefaultPreview",
        title = "Typst Preview"
      })
    end
  end, { desc = "Typst preview" }
  )
end)
