vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.numberwidth = 2
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.hlsearch = false
vim.opt.wrap = false
vim.opt.termguicolors = true
vim.opt.swapfile = false
vim.g.loaded_matchparen = true
vim.g.mapleader = " "
vim.opt.pumborder = "rounded"
vim.opt.winborder = "rounded"
vim.opt.guicursor = "a:block"
vim.opt.wildignore:append({
    "*/node_modules",
    "*/dist",
    "*/assets",
    "*/__pycache__",
    "*/.venv",
})

vim.keymap.set('n', '-', '<Plug>(nvim-dir-up)')

vim.api.nvim_create_autocmd({ "WinEnter", "BufWinEnter", "FileType" }, {
    callback = function()
        vim.wo.cursorline = true
        vim.wo.cursorlineopt = "number"
    end,
})

vim.api.nvim_create_autocmd("WinLeave", {
    callback = function()
        vim.wo.cursorline = false
    end,
})

vim.api.nvim_create_autocmd("TextYankPost", {
    pattern = "*",
    callback = function()
        vim.hl.hl_op({ higroup = "Visual", timeout = 45 })
    end,
})

if vim.g.neovide then
    vim.g.neovide_progress_bar_enabled = false
    vim.g.neovide_scale_factor = 1.0
    vim.o.guifont = "CaskaydiaMono Nerd Font:h13"

    vim.o.shell = "powershell -NoLogo"

    vim.keymap.set({ 'n', 'i', 'v', 't' }, '<C-=>', function()
        vim.g.neovide_scale_factor = vim.g.neovide_scale_factor + 0.1
    end, { desc = "Zoom In (Neovide)" })

    vim.keymap.set({ 'n', 'i', 'v', 't' }, '<C-->', function()
        vim.g.neovide_scale_factor = vim.g.neovide_scale_factor - 0.1
    end, { desc = "Zoom Out (Neovide)" })

    vim.opt.clipboard = "unnamedplus"
    vim.api.nvim_set_keymap('n', '<C-v>', '"+p', { noremap = true })
    vim.api.nvim_set_keymap('v', '<C-v>', '"+P', { noremap = true })
    vim.api.nvim_set_keymap('c', '<C-v>', '<C-R>+', { noremap = true })
    vim.api.nvim_set_keymap('i', '<C-v>', '<C-R>+', { noremap = true })
    vim.api.nvim_set_keymap('t', '<C-v>', '<C-\\><C-n>"+Pi', { noremap = true })
    vim.api.nvim_set_keymap('n', '<C-c>', '"+yy', { noremap = true })
    vim.api.nvim_set_keymap('v', '<C-c>', '"+y', { noremap = true })
end
