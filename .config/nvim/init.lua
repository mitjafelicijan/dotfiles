vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.number = true
vim.opt.cursorline = true
vim.opt.mouse = ""
vim.opt.wrap = false
vim.opt.scrolloff = 10
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.signcolumn = "yes"
vim.opt.guicursor = "a:block"
vim.opt.winborder = " , , , , , , , "
vim.opt.completeopt = { "menu", "menuone", "noselect" }
vim.cmd.colorscheme("wildcharm")
vim.api.nvim_set_hl(0, "FloatBorder", { link = "NormalFloat" })

-- Additional plugins

vim.pack.add({
	"https://github.com/mitjafelicijan/sniper.vim",
	"https://github.com/ctrlpvim/ctrlp.vim",
	"https://github.com/airblade/vim-gitgutter",
})

-- CtrlP

vim.g.ctrlp_use_caching = 0
vim.g.ctrlp_show_hidden = 1
vim.g.ctrlp_working_path_mode = "ra"
vim.g.ctrlp_custom_ignore = { dir = [[\v[\\/](vendor|node_modules|\.git|\.venv)$]] }

-- LSP

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		vim.lsp.semantic_tokens.enable(false, { bufnr = ev.buf })
		if client:supports_method("textDocument/completion") then
			vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
		end
	end,
})

vim.diagnostic.config({ status = { format = function(counts) return string.format("E:%d W:%d", counts[1] or 0, counts[2] or 0) end } })
vim.lsp.config("*", { capabilities = { textDocument = { hover = { contentFormat = { "plaintext" } } } } })

vim.lsp.config("clangd", {
	cmd = { "clangd" },
	filetypes = { "c", "cpp" },
	root_markers = { "compile_commands.json", "Makefile", ".git" },
})

vim.lsp.config("gopls", {
	cmd = { "gopls" },
	filetypes = { "go" },
	root_markers = { "go.mod", ".git" },
})

vim.lsp.enable({ "clangd", "gopls" })

-- Keybinds

vim.keymap.set("n", "<C-Right>", "<cmd>bnext<CR>")
vim.keymap.set("n", "<C-Left>", "<cmd>bprevious<CR>")
vim.keymap.set("n", "<C-q>", "<cmd>copen<CR>")
vim.keymap.set("n", "<C-b>", "<cmd>CtrlPBuffer<CR>")
vim.keymap.set("n", "<Leader>d", "<cmd>bd!<CR>")
vim.keymap.set("n", "<Leader>q", "<cmd>nohlsearch<CR>")
vim.keymap.set("n", "gd", vim.lsp.buf.definition)

-- NVIM Development stuff

vim.opt.runtimepath:prepend("~/Projects/foreman.nvim")
require("foreman").setup()
