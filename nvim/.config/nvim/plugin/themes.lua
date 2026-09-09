Config.now(function ()
  vim.pack.add({
    "https://github.com/rebelot/kanagawa.nvim",
    "https://github.com/thesimonho/kanagawa-paper.nvim"
    -- "https://github.com/webhooked/kanso.nvim"
  })

  local function set_theme()
    if vim.o.background == "light" then
      vim.cmd.colorscheme("kanagawa-lotus")
    else
      vim.cmd.colorscheme("kanagawa-paper-ink")
    end
  end

  set_theme()

  vim.api.nvim_create_autocmd("OptionSet", {
    pattern = "background",
    callback = set_theme
  })
end)
