-- Packer setup

local install_path = vim.fn.stdpath('data') .. '/site/pack/packer/start/packer.nvim'
local bootstrap = not vim.uv.fs_stat(install_path)
if bootstrap then
	local output = vim.fn.system({ 'git', 'clone', '--depth', '1', 'https://github.com/wbthomason/packer.nvim', install_path })
	assert(vim.v.shell_error == 0, output)
	vim.cmd.packadd('packer.nvim')
end

-- Packer uses the old name removed in Neovim 0.13.
vim.tbl_islist = vim.tbl_islist or vim.islist
local packer = require("packer")

packer.init {
	display = {
		open_fn = function()
			return require('packer.util').float { border = 'rounded' }
		end
	},
}

-- Plugin declarations

packer.startup(function(use)
	use 'wbthomason/packer.nvim'
	use { "catppuccin/nvim", as = "catppuccin" }
	-- Appearance
	use 'challenger-deep-theme/vim'
	use {
		'nvim-lualine/lualine.nvim',
		requires = { { 'kyazdani42/nvim-web-devicons', opt = true } },
	}

	-- Search
	use { 'junegunn/fzf.vim', requires = 'junegunn/fzf' }
	use {
		'nvim-telescope/telescope.nvim',
		tag = '0.1.6',
		requires = 'nvim-lua/plenary.nvim',
	}

	-- File manager
	use { 'mikavilpas/yazi.nvim', requires = 'nvim-lua/plenary.nvim' }

	-- Editing
	use 'junegunn/vim-easy-align'
	use 'lervag/vimtex'

	-- Language tooling
	use 'neovim/nvim-lspconfig'
	use 'mason-org/mason.nvim'
	use {
		'hrsh7th/nvim-cmp',
		requires = {
			'hrsh7th/cmp-nvim-lsp',
			'hrsh7th/cmp-vsnip',
			'hrsh7th/vim-vsnip',
			'hrsh7th/cmp-path',
			'hrsh7th/cmp-buffer',
		},
	}
end)

-- Sync on save

vim.api.nvim_create_autocmd('BufWritePost', {
	group = vim.api.nvim_create_augroup('PackerSyncOnSave', { clear = true }),
	pattern = vim.fn.stdpath('config') .. '/lua/plugins.lua',
	callback = function(event)
		assert(loadfile(event.match))('sync')
	end,
})

if bootstrap or ... == 'sync' then
	packer.sync()
	return false
end

-- Plugin setup
require('catppuccin').setup({ transparent_background = true })
vim.cmd.colorscheme('catppuccin-mocha')

vim.g.loaded_netrwPlugin = 1
require('yazi').setup({ open_for_directories = true })

require('lualine').setup({
	options = {
		theme = 'catppuccin-mocha',
		section_separators = { left = '', right = '' },
		component_separators = { left = '', right = '' },
	},
})

require('mason').setup({
	registries = {
		'github:mason-org/mason-registry',
		'github:Crashdummyy/mason-registry',
	},
})

local cmp = require('cmp')
cmp.setup({
	preselect = cmp.PreselectMode.None,
	snippet = {
		expand = function(args)
			vim.fn['vsnip#anonymous'](args.body)
		end,
	},
	mapping = cmp.mapping.preset.insert({
		['<C-b>'] = cmp.mapping.scroll_docs(-4),
		['<C-f>'] = cmp.mapping.scroll_docs(4),
		['<C-n>'] = cmp.mapping.select_next_item(),
		['<C-p>'] = cmp.mapping.select_prev_item(),
		['<C-e>'] = cmp.mapping.close(),
		['<Shift-Space>'] = cmp.mapping.complete(),
		['<CR>'] = cmp.mapping.confirm { select = true },
	}),
	sources = {
		{ name = 'nvim_lsp' },
		{ name = 'vsnip' },
		{ name = 'path' },
		{ name = 'buffer' },
	},
})

return true
