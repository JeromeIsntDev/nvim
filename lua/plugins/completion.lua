-- Autocomplete from LSP, file paths, snippets and words in open buffers.
-- Off at startup. <leader>ac (space a c) in normal mode toggles it.
-- Keys: <C-n>/<C-p> move, <C-y> accept, <C-e> close, <C-space> open menu
return {
  'saghen/blink.cmp',
  version = '1.*',
  init = function()
    vim.g.autocomplete = false
    vim.keymap.set('n', '<leader>ac', function()
      vim.g.autocomplete = not vim.g.autocomplete
      print('Autocomplete Suggestions is toggled ' .. (vim.g.autocomplete and 'on' or 'off'))
    end, { desc = 'Toggle autocomplete' })
  end,
  opts = {
    enabled = function() return vim.g.autocomplete and vim.bo.buftype ~= 'prompt' end,
    keymap = { preset = 'default' },
  },
}
