Config.on_filetype("c,cpp,rust", function ()
  vim.pack.add({ "https://github.com/0xdeadf1sh/AssemblyForNeovim" })
  require("asm").setup()
end)
