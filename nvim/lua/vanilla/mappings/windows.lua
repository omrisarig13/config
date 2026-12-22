vim.keymap.set('n', '<C-Right>', [[<cmd>vertical resize +5<cr>]])  -- make the window biger vertically
vim.keymap.set('n', '<C-Left>', [[<cmd>vertical resize -5<cr>]])   -- make the window smaller vertically
vim.keymap.set('n', '<C-Up>', [[<cmd>horizontal resize +2<cr>]])   -- make the window bigger horizontally by pressing shift and =
vim.keymap.set('n', '<C-Down>', [[<cmd>horizontal resize -2<cr>]]) -- make the window smaller horizontally by pressing shift and -

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- <C-l> is multi-use, because now (v0.13) it has a default implementation.
-- 1. Ends a multicursor session if one is active
-- 2. otherwise it moves focus to the right window.
local multicursor_ns = vim.api.nvim_create_namespace('nvim.multicursor')
vim.keymap.set('n', '<C-l>', function()
  local has_multicursors = #vim.api.nvim_buf_get_extmarks(0, multicursor_ns, 0, -1, { limit = 1 }) > 0
  if has_multicursors then
    -- Same as the default <C-l> (:h CTRL-L-default), which also clears the multicursors.
    vim.cmd('nohlsearch | diffupdate')
    vim.api.nvim_buf_clear_namespace(0, multicursor_ns, 0, -1)
    vim.cmd('normal! \12')
  else
    vim.cmd.wincmd('l')
  end
end, { desc = 'End multicursor session, or move focus to the right window' })
