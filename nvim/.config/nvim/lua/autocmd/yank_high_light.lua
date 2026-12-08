local ag = vim.api.nvim_create_augroup
local ac = vim.api.nvim_create_autocmd
local highlight_group = ag('YankHighlight',  {clear = true})

ac('TextYankPost', {
	callback = function()
    local y = vim.highlight.on_yank -- Nvim 0.12
    if vim.hl and vim.hl.hl_op then
			y = vim.hl.hl_op              -- Nvim 0.13+
		end
		y({timeout = 170})
	end,
	group = highlight_group,
})
