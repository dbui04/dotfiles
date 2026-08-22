vim.pack.add({ "https://github.com/atiladefreitas/dooing", "https://github.com/atiladefreitas/bloocky" })

-- Dooing setup
require("dooing").setup({
  ui = { style = "modern" }
})

-- Bloocky setup
local secrets = require("secrets")

require("bloocky").setup({
  sync = {
    enabled = true,
    accounts = {
      {
        id = "icloud",
        provider = "caldav",
        url = "https://caldav.icloud.com/",
        username = secrets.icloud_email,
        password_cmd = {
          "security",
          "find-generic-password",
          "-a",
          "bloocky",
          "-s",
          "bloocky-icloud",
          "-w"
        }
      }
    }
  }
})
