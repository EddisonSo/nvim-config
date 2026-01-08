if vim.g.treesitter_branch ~= 'main' then
    return {}
end

vim.api.nvim_create_autocmd('FileType', {
    callback = function(event)
	local ignored_fts = {
	    'snacks_dashboard',
	    'snacks_notif',
	    'snacks_input',
	    'prompt',
	}
	if vim.tbl_contains(ignored_fts, event.match) then
	    return
	end

	local ok, nvim_treesitter = pcall(require, 'nvim-treesitter')
	if not ok then
	    return
	end

	local ft = vim.bo[event.buf].ft
	local lang = vim.treesitter.language.get_lang(ft)
	nvim_treesitter.install({ lang }):await(function(err)
	    if err then
		vim.notify('Error installing treesitter for ' .. lang .. ': ' .. err)
		return
	    end
	    pcall(vim.treesitter.start, event.buf)
	    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	    vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
	end)
    end,
})

return {
    {
	'nvim-treesitter/nvim-treesitter',
	branch = 'main',
	event = 'VeryLazy',
	dependencies = {
	    { 'folke/ts-comment.nvim', opts = {} }
	},
	build = function()
	    if vim.fn.exists(':TSUpdate') == 2 then
	    	vim.cmd.TSUpdate()
	    end
	end,
	opts = {},
	config = function(_,_)
	    local ensure_installed = {
		'bash',
		'c',
		'cpp',
		'css',
		'html',
		'javascript',
		'json',
		'lua',
		'markdown',
		'gitcommit',
		'python',
		'markdown_inline',
		'vim',
		'vimdoc',
		'yaml',
	    }

	    local ok, nvim_treesitter = pcall(require, 'nvim-treesitter')
	    if not ok then
		return
	    end
	end,
    },

    {
	'nvim-treesitter/nvim-treesitter-textobjects',
	branch = 'main',
	event = 'VeryLazy',
	opts = {
	    move = { enable = false },
	    swap = { enable = false },
	},
    },
}
