Config.later(function ()
  vim.pack.add({
    "https://github.com/folke/flash.nvim"
  })

  require("flash").setup({
    modes = {
      char = {
        enabled = false
      }
    }
  })

  local map = vim.keymap.set

  map({ "n", "x", "o" }, "<leader>s", function ()
    require("flash").jump()
  end, { desc = "Flash jump" }
  )
end)
