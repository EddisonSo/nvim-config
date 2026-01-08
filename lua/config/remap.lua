local harpoon = require("harpoon")
local osc52  = require("osc52")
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

vim.keymap.set("n", "<leader>a", function()
    harpoon:list():add()
end, { desc = "Add file to Harpoon" })

vim.keymap.set("n", "<C-m>", function()
    harpoon:list():toggle_quick_menu()
end, { desc = "Toggle Harpoon quick menu" })

vim.keymap.set("n", "<leader>1", function()
    harpoon:list():select(1)
end, { desc = "Go to Harpoon file 1" })

vim.keymap.set("n", "<leader>2", function()
    harpoon:list():select(2)
end, { desc = "Go to Harpoon file 2" })

vim.keymap.set("n", "<leader>3", function()
    harpoon:list():select(3)
end, { desc = "Go to Harpoon file 3" })

vim.keymap.set("n", "<leader>4", function()
    harpoon:list():select(4)
end, { desc = "Go to Harpoon file 4" })

vim.keymap.set("n", "<leader>y", function()
    osc52:copy_operator()
end, { expr = true, desc = "Copy current file path to clipboard" })

vim.keymap.set("v", "<leader>y", function()
    osc52:copy_operator()
end, { desc = "Copy selected file path to clipboard" })

vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
vim.keymap.set("n", "<leader>fg", builtin.git_files, { desc = "Telescope live grep" })
vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Telescope buffers" })
vim.keymap.set("n", "<leader>fl", builtin.live_grep, { desc = "Telescope live grep" })

vim.keymap.set("n", "<leader>gd", builtin.lsp_definitions, { desc = "Telescope LSP definitions" })
vim.keymap.set("n", "<leader>gr", builtin.lsp_references, { desc = "Telescope LSP references" })
vim.keymap.set("n", "<leader>gi", builtin.lsp_implementations, { desc = "Telescope LSP implementations" })

