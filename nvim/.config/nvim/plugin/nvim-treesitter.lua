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
  if #missing > 0 then
    require("nvim-treesitter").install(missing)
  end

  local filetypes = {}

  for _, lang in ipairs(languages) do
    for _, ft in ipairs(vim.treesitter.language.get_filetypes(lang)) do
      table.insert(filetypes, ft)
    end
  end

  local ts_start = function (ev)
    vim.treesitter.start(ev.buf)
  end
  Config.new_autocmd('FileType', filetypes, ts_start, 'Start tree-sitter')
end)
