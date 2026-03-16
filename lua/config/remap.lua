local builtin = require("telescope.builtin")

vim.g.mapleader = " "

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")
vim.keymap.set("n", "<leader>pv", "<CMD>Oil<CR>")

vim.keymap.set({"n", "v"}, "<leader>tn", "<CMD>tabnew<CR>")

vim.keymap.set({"n", "v"}, "<leader>t1", "1gt")
vim.keymap.set({"n", "v"}, "<leader>t2", "2gt")
vim.keymap.set({"n", "v"}, "<leader>t3", "3gt")
vim.keymap.set({"n", "v"}, "<leader>t4", "4gt")
vim.keymap.set({"n", "v"}, "<leader>t5", "5gt")
vim.keymap.set({"n", "v"}, "<leader>t6", "6gt")
vim.keymap.set({"n", "v"}, "<leader>t7", "7gt")

vim.keymap.set("n", "dl", vim.diagnostic.open_float, {
    noremap = true,
    silent = true,
    desc = "Open diagnostic float",
})

vim.keymap.set("n", "dp", vim.diagnostic.goto_prev, {
    noremap = true,
    silent = true,
    desc = "Go to previous diagnostic",
})

vim.keymap.set("n", "dn", vim.diagnostic.goto_next, {
    noremap = true,
    silent = true,
    desc = "Go to next diagnostic",
})

vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]], { noremap = true })

vim.keymap.set('n', '<leader>st', function()
    vim.cmd('vsplit')
    vim.cmd('wincmd l')
    vim.cmd('terminal')
    vim.cmd('startinsert')
end, { noremap = true, silent = true, desc = "Open terminal in vertical split" })

-- Horizontal resize (current split)
vim.keymap.set('n', '<C-Left>', '<CMD>vertical resize -5<CR>', { noremap = true, silent = true })
vim.keymap.set('n', '<C-Right>', '<CMD>vertical resize +5<CR>', { noremap = true, silent = true })

-- Vertical resize (current split)
vim.keymap.set('n', '<C-Up>', '<CMD>resize +3<CR>', { noremap = true, silent = true })
vim.keymap.set('n', '<C-Down>', '<CMD>resize -3<CR>', { noremap = true, silent = true })

vim.keymap.set('t', '<C-Space>', [[<C-\><C-n>:q<CR>]], { noremap = true, silent = true, desc = "Exit terminal mode" })


vim.keymap.set({"n", "v"}, "<leader>y", '"+y', { desc = "Copy to system clipboard" })
vim.keymap.set("n", "<leader>Y", '"+Y', { desc = "Copy line to system clipboard" })

vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
vim.keymap.set("n", "<leader>fg", builtin.git_files, { desc = "Telescope live grep" })
vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Telescope buffers" })
vim.keymap.set("n", "<leader>fl", builtin.live_grep, { desc = "Telescope live grep" })

vim.keymap.set("n", "<leader>gd", builtin.lsp_definitions, { desc = "Telescope LSP definitions" })
vim.keymap.set("n", "<leader>gr", builtin.lsp_references, { desc = "Telescope LSP references" })
vim.keymap.set("n", "<leader>gi", builtin.lsp_implementations, { desc = "Telescope LSP implementations" })
vim.keymap.set("n", "<leader>gn", vim.lsp.buf.incoming_calls, { desc = "LSP incoming calls" })
vim.keymap.set("n", "<leader>go", vim.lsp.buf.outgoing_calls, { desc = "LSP outgoing calls" })

vim.keymap.set("n", "<leader>wh", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<leader>wj", "<C-w>j", { desc = "Move to below window" })
vim.keymap.set("n", "<leader>wk", "<C-w>k", { desc = "Move to above window" })
vim.keymap.set("n", "<leader>wl", "<C-w>l", { desc = "Move to right window" })

