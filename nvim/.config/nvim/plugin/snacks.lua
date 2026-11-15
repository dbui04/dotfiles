Config.now(function ()
  vim.pack.add({
    "https://github.com/folke/snacks.nvim"
  })

  require("snacks").setup({
    picker = { focus = "list" },
    indent = {},
    image = { enabled = false }
  })

  local map = vim.keymap.set

  -- Picker
  map("n", "<leader><space>", function ()
    Snacks.picker.smart()
  end, { desc = "Find smart files" }
  )

  map("n", "<leader>ff", function ()
    Snacks.picker.files()
  end, { desc = "Find files" }
  )

  map("n", "<leader>fg", function ()
    Snacks.picker.grep()
  end, { desc = "Grep" }
  )

  map("n", "<leader>fb", function ()
    Snacks.picker.buffers()
  end, { desc = "Buffers" }
  )

  map("n", "<leader>fr", function ()
    Snacks.picker.recent()
  end, { desc = "Recent files" }
  )

  -- Git
  map("n", "<leader>gl", function ()
    Snacks.picker.git_log()
  end, { desc = "Git log" }
  )

  map("n", "<leader>gL", function ()
    Snacks.picker.git_log_line()
  end, { desc = "Git log line" }
  )

  map("n", "<leader>gs", function ()
    Snacks.picker.git_status()
  end, { desc = "Git status" }
  )

  map("n", "<leader>gS", function ()
    Snacks.picker.git_stash()
  end, { desc = "Git stash" }
  )

  map("n", "<leader>gd", function ()
    Snacks.picker.git_diff()
  end, { desc = "Git diff" }
  )

  map("n", "<leader>gf", function ()
    Snacks.picker.git_log_file()
  end, { desc = "Git log file" }
  )

  -- Explorer
  map("n", "<leader>e", function ()
    Snacks.explorer()
  end, { desc = "Explorer" }
  )

  -- Buffer delete
  map("n", "<leader>bd", function ()
    Snacks.bufdelete()
  end, { desc = "Delete buffer" }
  )
end)
