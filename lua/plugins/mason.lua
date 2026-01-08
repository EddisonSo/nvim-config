return {
    {
	"williamboman/mason.nvim",
	build = ":MasonUpdate",
	config = function()
	    require("mason").setup()
	end,
    },

    {
	"williamboman/mason-lspconfig.nvim",
	dependencies = { "williamboman/mason.nvim", "neovim/nvim-lspconfig" },
	config = function()
	    require("mason-lspconfig").setup({
		ensure_installed = {
		    "bashls",
		    "cssls",
		    "html",
		    "jsonls",
		    "lua_ls",
		    "basedpyright",
		    "clangd",
		    "yamlls",
		},
		automatic_installation = true,
	    })
	end,
    },
}
