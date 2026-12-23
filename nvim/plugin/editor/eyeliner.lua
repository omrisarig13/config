vim.schedule(function()
  vim.pack.add({
    {
      src = 'gh:jinh0/eyeliner.nvim',
      version = 'main',
    },
  })

  require('eyeliner').setup({})
end)
