-- Golang
vim.lsp.enable('gopls')

-- vim.lsp.config("roslyn", {
-- 	cmd = {
-- 		"roslyn-language-server",
-- 		"--stdio",
-- 	}
-- })
--
-- vim.lsp.enable('roslyn')

-- Lua
vim.lsp.config(
    'lua_ls',
    {
        settings = {
            Lua = {
                diagnostics = {globals = {"vim", "require"},},
                runtime = {
                    version = "LuaJIT",
                },
                telemetry = {enable = false,},
                workspace = {
                    library = {vim.env.VIMRUNTIME,},
                },
            },
        }
    }
)

vim.lsp.enable('lua_ls')

