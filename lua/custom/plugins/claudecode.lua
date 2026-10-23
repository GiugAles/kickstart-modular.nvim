-- Claude Code IDE integration: runs the `claude` CLI in a terminal split and
-- shares the current file, selection and diagnostics with it over a local
-- WebSocket (same protocol as the VS Code / JetBrains extensions).
-- https://github.com/coder/claudecode.nvim
--
-- The terminal provider defaults to 'auto': it uses snacks.nvim when installed
-- and silently falls back to Neovim's native terminal otherwise.

vim.pack.add { 'https://github.com/coder/claudecode.nvim' }

require('claudecode').setup {}

require('which-key').add {
  { '<leader>a', group = '[A]I / Claude Code', mode = { 'n', 'v' } },
}

local map = function(keys, cmd, desc, mode) vim.keymap.set(mode or 'n', keys, cmd, { desc = desc }) end

map('<leader>ac', '<Cmd>ClaudeCode<CR>', '[C]laude toggle')
map('<leader>af', '<Cmd>ClaudeCodeFocus<CR>', 'Claude [F]ocus')
map('<leader>ar', '<Cmd>ClaudeCode --resume<CR>', 'Claude [R]esume')
map('<leader>aC', '<Cmd>ClaudeCode --continue<CR>', 'Claude [C]ontinue')
map('<leader>am', '<Cmd>ClaudeCodeSelectModel<CR>', 'Claude select [M]odel')
map('<leader>ab', '<Cmd>ClaudeCodeAdd %<CR>', 'Add current [B]uffer to Claude')
map('<leader>as', '<Cmd>ClaudeCodeSend<CR>', '[S]end selection to Claude', 'v')
map('<leader>aa', '<Cmd>ClaudeCodeDiffAccept<CR>', '[A]ccept Claude diff')
map('<leader>ad', '<Cmd>ClaudeCodeDiffDeny<CR>', '[D]eny Claude diff')

-- In the file explorer, <leader>as adds the file under the cursor instead.
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('custom-claudecode-tree', { clear = true }),
  pattern = { 'neo-tree', 'netrw', 'minifiles' },
  callback = function(ev) vim.keymap.set('n', '<leader>as', '<Cmd>ClaudeCodeTreeAdd<CR>', { buffer = ev.buf, desc = '[S]end file to Claude' }) end,
})

-- vim: ts=2 sts=2 sw=2 et
