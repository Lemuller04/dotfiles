vim.keymap.set("n", "-", "<cmd>Oil --float<CR>", { desc = "Open parent directory in Oil" })
vim.keymap.set("n", "gl", function()
	vim.diagnostic.open_float()
end, { desc = "Open diagnostics in float" })
vim.keymap.set("n", "<leader>cf", function()
	require("conform").format({ lsp_format = "fallback" })
end, { desc = "Format current file" })

vim.keymap.set("n", "<leader>B", function()
	vim.opt.spell = not vim.opt.spell
	print("Spell check: " .. tostring(vim.opt.spell:get()))
end, { desc = "Toggle spell checking" })
