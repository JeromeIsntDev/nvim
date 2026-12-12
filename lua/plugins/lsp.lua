-- Language servers must be installed separately and on your PATH:
--   clangd (C/C++):  scoop install llvm
--   gopls  (Go):     go install golang.org/x/tools/gopls@latest
--
-- Neovim's built-in keymaps once a server attaches:
--   K hover, grn rename, gra code action, grr references, gri implementation,
--   gO symbols, <C-]> go to definition, <C-s> signature help
return {
  'neovim/nvim-lspconfig',
  config = function()
    vim.lsp.enable({ 'clangd', 'gopls' })

    -- Don't show errors and warnings
    vim.diagnostic.enable(false)
  end,
}
