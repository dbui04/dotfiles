-- require("mini.surround").setup() -- Add, delete and jump to surrounding brackets
-- require("mini.pairs").setup() -- Auto-pair brackets

Config.now_if_args(function ()
  local completion = require("mini.completion")

  completion.setup({
    lsp_completion = {
      source_func = "omnifunc",
      auto_setup = false,
      -- Work around mini.snippets errors on implicit completion acceptance.
      snippet_insert = vim.snippet.expand
    }
  })

  local group = vim.api.nvim_create_augroup("config-completion", {
    clear = true
  })

  vim.api.nvim_create_autocmd("LspAttach", {
    group = group,
    callback = function (event)
      vim.bo[event.buf].omnifunc = "v:lua.MiniCompletion.completefunc_lsp"
    end,
    desc = "Enable Mini completion for LSP buffer"
  })

  vim.lsp.config("*", {
    capabilities = completion.get_lsp_capabilities()
  })
end)

Config.later(function () require("mini.diff").setup() end) -- Show git diff

Config.now(function () require("mini.icons").setup() end) -- Provide file icons

Config.now(function () require("mini.statusline").setup() end) -- Show status line

Config.later(function ()
  local snippets = require("mini.snippets")

  -- Snippets
  snippets.setup({
    snippets = {
      snippets.gen_loader.from_lang()
    },

    mappings = {
      expand = "",
      jump_next = "",
      jump_prev = "",
      stop = "<C-c>"
    },

    expand = {
      insert = function (snippet)
        return snippets.default_insert(snippet, {
          empty_tabstop = "",
          empty_tabstop_final = ""
        })
      end
    }
  })

  for _, group in ipairs({
    "MiniSnippetsCurrent",
    "MiniSnippetsCurrentReplace",
    "MiniSnippetsFinal",
    "MiniSnippetsUnvisited",
    "MiniSnippetsVisited"
  }) do
    vim.api.nvim_set_hl(0, group, {})
  end

  -- Smart Tab behavior
  local map_multistep = require("mini.keymap").map_multistep

  map_multistep({ "i", "s" }, "<Tab>", {
    "vimsnippet_next",
    "minisnippets_next",
    "minisnippets_expand"
  })

  map_multistep({ "i", "s" }, "<S-Tab>", {
    "vimsnippet_prev",
    "minisnippets_prev"
  })
end)
