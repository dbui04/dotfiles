Config.later(function ()
  vim.pack.add({
    "https://github.com/MeanderingProgrammer/render-markdown.nvim"
  },
    {
      load = false
    })

  vim.api.nvim_create_autocmd("FileType", {
    pattern = "markdown",
    once = true,
    callback = function ()
      vim.cmd.packadd("render-markdown.nvim")

      require("render-markdown").setup({
        file_types = { "markdown" }
      })

      require("render-markdown").enable()
    end
  })
end)
