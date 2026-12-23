vim.schedule(function()
  vim.pack.add({
    {
      src = 'gh:omrisarig13/gerrit-blame.nvim',
      version = 'main',
    },
  })

  local function copy_url_to_clipboard(url)
    vim.fn.setreg('+', url)
  end

  local gerrit_blame = require('gerrit-blame')
  gerrit_blame.setup({
    gerrit_hosts = { 'gerrit.ci.demant.com' },
    default_host = 'gerrit.ci.demant.com',
    fugitive_enabled = true,
    open_in_browser_action = copy_url_to_clipboard,
  })
  vim.keymap.set(
    'n',
    '<leader>gR',
    gerrit_blame.open_gerrit,
    { desc = 'Open [G]errit [R]eview for last commit of current line' }
  )
end)
