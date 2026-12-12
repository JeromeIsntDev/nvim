do
    vim.loader.enable()

    -- Spaces & Tabs
    vim.o.tabstop = 4
    vim.o.shiftwidth = 4
    vim.o.expandtab = true
    vim.opt.wrap = false

    vim.g.mapleader = ' '
    vim.g.maplocalleader = ' '

    vim.g.have_nerd_font = true

    -- Line Numbers
    vim.o.number = true
    vim.o.relativenumber = true
    vim.o.cursorline = true

    -- Inputs
    vim.o.showmode = false
    vim.o.updatetime = 250
    vim.o.timeoutlen = 1000

    vim.o.list = true
    vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

    vim.o.confirm = true

    -- Standard Keymaps
    vim.keymap.set('n', '<leader>ex', ':<S-e>x<CR>')

    -- Change the working directory to the current file's folder
    vim.keymap.set('n', '<leader>cd', function()
        if vim.bo.buftype ~= '' or vim.fn.expand('%') == '' then return end
        vim.cmd.cd(vim.fn.expand('%:p:h'))
        print('cwd: ' .. vim.fn.getcwd())
    end, { desc = 'cd to current file' })

    -- Colours (edit colors/custom.lua)
    vim.cmd.colorscheme('custom')
end


-- Plugins
do
    -- Bootstrap lazy.nvim
    local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
    if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
    if vim.v.shell_error ~= 0 then
      vim.api.nvim_echo({
        { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
        { out, "WarningMsg" },
        { "\nPress any key to exit..." },
      }, true, {})
      vim.fn.getchar()
      os.exit(1)
    end
end
vim.opt.rtp:prepend(lazypath)

    -- Setup lazy.nvim
    require("lazy").setup({
      spec = {
        { import = "plugins" },
      },
    })
end
