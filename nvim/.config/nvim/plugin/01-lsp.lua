vim.pack.add({
	"https://github.com/neovim/nvim-lspconfig",
})

-- C/C++
vim.lsp.enable("clangd")

-- Python
vim.lsp.enable({ "ty", "ruff" })

-- Rust
vim.lsp.enable("rust_analyzer")

-- Bash
vim.lsp.enable("bashls")

-- Lua
vim.lsp.enable("emmylua_ls")

-- TOML
vim.lsp.enable("tombi")

-- require("mason").setup()
--
-- require("mason-lspconfig").setup({
-- 	ensure_installed = {
-- 		"tombi",
-- 		"jsonls",
-- 		"astro",
-- 	},
-- })

-- require("mason-tool-installer").setup({
-- 	ensure_installed = { "denols" },
-- })
