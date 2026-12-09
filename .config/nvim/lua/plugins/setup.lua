vim.cmd.colorscheme('challenger_deep')

require('ranger-nvim').setup({ replace_netrw = true })

require('lualine').setup({
	options = {
		theme = 'challenger_deep',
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
		['<C-p>'] = cmp.mapping.select_prev_item(),
		['<C-n>'] = cmp.mapping.select_next_item(),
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
