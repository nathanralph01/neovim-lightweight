require("neo-tree").setup({
  filesystem = {
    filtered_items = {
      visible = true,          -- show hidden files
      show_hidden_count = true,
      hide_dotfiles = false,   -- don't hide dotfiles
      hide_gitignored = false, -- don't hide gitignored files
    },
    follow_current_file = {
      enabled = true,
    },
  },
})

vim.keymap.set('n', '<leader>e', ':Neotree toggle<CR>', { noremap = true, silent = true })
vim.keymap.set('n', '<Esc>', ':Neotree close<CR>', { buffer = true, silent = true })

-- Mappings for navigation
vim.keymap.set('n', '<C-h>', '<C-w>h', { noremap = true, silent = true })
vim.keymap.set('n', '<C-j>', '<C-w>j', { noremap = true, silent = true })
vim.keymap.set('n', '<C-k>', '<C-w>k', { noremap = true, silent = true })
vim.keymap.set('n', '<C-l>', '<C-w>l', { noremap = true, silent = true })
vim.keymap.set('n', '<C-Left>', '<C-w>h', { noremap = true, silent = true })
vim.keymap.set('n', '<C-Down>', '<C-w>j', { noremap = true, silent = true })
vim.keymap.set('n', '<C-Up>', '<C-w>k', { noremap = true, silent = true })
vim.keymap.set('n', '<C-Right>', '<C-w>l', { noremap = true, silent = true })
