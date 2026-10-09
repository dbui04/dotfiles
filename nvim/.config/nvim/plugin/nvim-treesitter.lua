Config.now_if_args(function ()
  local ts_update = function () vim.cmd('TSUpdate') end
  Config.on_packchanged('nvim-treesitter', { 'update' }, ts_update, ':TSUpdate')

  vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter" })

  local languages = {
    "astro", "rust", "c", "python", "lua", "markdown", "html", "yaml", "bash", "json", "toml", "typst", "nu", "matlab"
  }

  local missing = vim.tbl_filter(function (lang)
    return #vim.api.nvim_get_runtime_file("parser/" .. lang .. ".*", false) == 0
  end, languages)

  local filetypes = {}

  for _, lang in ipairs(languages) do
    for _, ft in ipairs(vim.treesitter.language.get_filetypes(lang)) do
      table.insert(filetypes, ft)
    end
  end

  local ts_start = function (ev)
    local lang = vim.treesitter.language.get_lang(vim.bo[ev.buf].filetype)
    if lang and vim.treesitter.language.add(lang) then
      vim.treesitter.start(ev.buf, lang)
    end
  end
  Config.new_autocmd('FileType', filetypes, ts_start, 'Start tree-sitter')

  if #missing > 0 then
    require("nvim-treesitter").install(missing):await(vim.schedule_wrap(function (err)
      if err then
        vim.notify(tostring(err), vim.log.levels.ERROR)
      end

      -- Retry loaded buffers after asynchronous parser installation finishes.
      for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
        if vim.api.nvim_buf_is_loaded(bufnr)
          and vim.tbl_contains(filetypes, vim.bo[bufnr].filetype) then
          ts_start({ buf = bufnr })
        end
      end
    end))
  end
end)
