vim.schedule(function()
  vim.pack.add({
    {
      src = 'gh:folke/flash.nvim',
      version = 'main',
    },
  })

  local flash = require('flash')
  flash.setup({
    modes = {
      -- search = {
      --   enabled = true,
      -- },
      char = {
        enabled = false,
      },
    },
  })

  vim.keymap.set({ 'n', 'x', 'o' }, 'ss', function()
    flash.jump()
  end, { desc = 'Flash' })
  vim.keymap.set('n', '<leader>ls', function()
    flash.toggle()
  end, { desc = 'f[L]ash Toggle [S]earch' })
  vim.keymap.set('o', 'r', function()
    flash.remote()
  end, { desc = 'Remote Flash' })
end)
