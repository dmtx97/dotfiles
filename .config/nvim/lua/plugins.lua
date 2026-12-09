local install_path = vim.fn.stdpath('data') .. '/site/pack/packer/start/packer.nvim'
local bootstrap = not vim.uv.fs_stat(install_path)
if bootstrap then
	local output = vim.fn.system({ 'git', 'clone', '--depth', '1', 'https://github.com/wbthomason/packer.nvim', install_path })
	assert(vim.v.shell_error == 0, output)
	vim.cmd.packadd('packer.nvim')
end

local packer = require("packer")

packer.init {
	display = {
		open_fn = function()
			return require('packer.util').float { border = 'rounded' }
		end
	},
}

packer.startup(function(use)
	use 'wbthomason/packer.nvim'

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

	use "kelly-lin/ranger.nvim"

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

vim.api.nvim_create_autocmd('BufWritePost', {
	group = vim.api.nvim_create_augroup('PackerSyncOnSave', { clear = true }),
	pattern = vim.fn.stdpath('config') .. '/lua/plugins.lua',
	callback = function(event)
		dofile(event.match)
		packer.sync()
	end,
})

if bootstrap then
	packer.sync()
	return false
end

return true
