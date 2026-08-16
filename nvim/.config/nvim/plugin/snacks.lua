vim.pack.add({
  "https://github.com/folke/snacks.nvim"
})

require("snacks").setup({
  picker = { focus = "list" },
  terminal = { shell = "nu" },
  image = {},
  indent = {},
  explorer = {}
})

local map = vim.keymap.set

-- Picker
-- -- find
map("n", "<leader><space>", Snacks.picker.smart, { desc = "Find smart files" })
map("n", "<leader>ff", Snacks.picker.files, { desc = "Find files" })
map("n", "<leader>fg", Snacks.picker.grep, { desc = "Grep" })
map("n", "<leader>fb", Snacks.picker.buffers, { desc = "Buffers" })
map("n", "<leader>fr", Snacks.picker.recent, { desc = "Recent files" })
-- -- git
map("n", "<leader>gl", Snacks.picker.git_log, { desc = "Git log" })
map("n", "<leader>gL", Snacks.picker.git_log_line, { desc = "Git log line" })
map("n", "<leader>gs", Snacks.picker.git_status, { desc = "Git status" })
map("n", "<leader>gS", Snacks.picker.git_stash, { desc = "Git stash" })
map("n", "<leader>gd", Snacks.picker.git_diff, { desc = "Git diff" })
map("n", "<leader>gf", Snacks.picker.git_log_file, { desc = "Git log file" })

-- Explorer
vim.keymap.set("n", "<leader>e", function () Snacks.explorer() end, { desc = "Explorer" })

-- Terminal
map({ "n", "t" }, "<C-/>", Snacks.terminal.focus, { desc = "Terminal" })

-- Bufdelete
map("n", "<leader>bd", function () Snacks.bufdelete() end, { desc = "Delete buffer" })
