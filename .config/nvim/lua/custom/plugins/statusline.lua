StatusLine = {}

-- Highlights
vim.api.nvim_set_hl(0, "StatusLineL0", { fg = "#ffffff", bold = false })

-- Create statusline
function StatusLine.active()
	return "%q%< %f%< %#StatusLineL0#%h%m%r%=%b" 
end

function StatusLine.delete()
	return " %t"
end

-- Creating a group
group = vim.api.nvim_create_augroup('statusLineActive', {clear = true})

-- Use nvim.api to create the statusline
vim.api.nvim_create_autocmd({'BufEnter', 'WinEnter'}, {
group =  group,
callback = function()
	vim.opt.statusline = "%!v:lua.StatusLine.active()"
end
})

vim.api.nvim_create_autocmd({'BufLeave', 'WinLeave'}, {
group =  group,
callback = function ()
	vim.opt.statusline = "%!:lua.StatusLine.delete()"
end
})
