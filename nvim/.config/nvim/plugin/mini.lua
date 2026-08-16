vim.pack.add({ "https://github.com/nvim-mini/mini.nvim" })

-- require("mini.ai").setup()
require("mini.surround").setup() -- Add, delete and jump to surrounding brackets
require("mini.pairs").setup() -- Auto-pair brackets
require("mini.move").setup() -- Move selected text around

require("mini.completion").setup() -- Show lsp suggestions

require("mini.diff").setup() -- Show git diff
require("mini.icons").setup() -- Provide file icons
require("mini.statusline").setup() -- Show status line
