vim.api.nvim_create_autocmd("PackChanged", {
  callback = function (ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == "nvim-treesitter" and kind == "update" then
      if not ev.data.active then
        vim.cmd.packadd("nvim-treesitter")
      end
      vim.cmd("TSUpdate")
    end
  end
})

vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter" })

require("nvim-treesitter").install({
  "astro",
  "rust",
  "cpp",
  "c",
  "python",
  "lua",
  "markdown",
  "markdown_inline",
  "html",
  "yaml",
  "bash",
  "json"
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "c", "cpp", "python", "rust", "markdown", "lua", "html", "astro", "bash", "json", "yaml" },
  callback = function ()
    vim.treesitter.start()
  end
})
