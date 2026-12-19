-- File tree. <leader>tv (space t v) in normal mode toggles it.
-- The tree opens at the current working directory and follows it when it changes.
-- Inside the tree: <CR> open, a create, d delete, r rename, g? list all keys
return {
  'nvim-tree/nvim-tree.lua',
  config = function()
    require('nvim-tree').setup({
      sync_root_with_cwd = true,
      hijack_netrw = false, -- keep :Ex (<leader>ex) opening netrw
      filesystem_watchers = { enable = false },
      git = { enable = false },
    })
    vim.keymap.set('n', '<leader>tv', ':NvimTreeToggle<CR>', { desc = 'Toggle tree view' })
  end,
}
