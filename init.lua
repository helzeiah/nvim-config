vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.g.have_nerd_font = true

require("config.lazy")

-- cool defaults
vim.o.shiftwidth = 4

vim.o.expandtab = true
vim.o.showmode = false
vim.o.breakindent = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.signcolumn = "yes"
vim.o.updatetime = 250
vim.o.timeoutlen = 300
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.undofile = true
vim.o.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
vim.o.inccommand = "split"
vim.o.cursorline = true
vim.o.scrolloff = 10
vim.o.confirm = true
vim.o.tabstop = 4
vim.o.number = true
vim.g.disable_autoformat = true

vim.o.relativenumber = true
vim.o.clipboard = "unnamedplus"

-- cool keymaps

-- clears highlights when pressing <Esc> after search in N
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- CTRL+<hjkl> for switching windows in sp nav
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- lua execution
vim.keymap.set("n", "<space><space>x", "<cmd>source %<CR>", { desc = "Execute file" })
vim.keymap.set("n", "<space>x", ":.lua<CR>", { desc = "Execute line" })
vim.keymap.set("v", "<space>x", ":lua<CR>", { desc = "Execute selected" })

-- run python or javascript file
vim.keymap.set("n", "<leader>r", function()
	local ft = vim.bo.filetype
	if ft == "javascript" then
		vim.cmd("!node %")
	elseif ft == "python" then
		vim.cmd("!python3 %")
	else
		print("No run command for " .. ft)
	end
end, { desc = "[R]un file" })

-- Highlight when yanking (copying) text
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank()
	end,
})
