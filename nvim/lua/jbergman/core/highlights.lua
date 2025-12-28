-- Define a specific highlight for the 'Todo' group
-- This will be used by 'todo-comments.nvim' if you linked it with `link = 'Todo'`
-- in your plugin config.
-- Choose colors that stand out against your chosen colorscheme's comment color.
vim.api.nvim_set_hl(0, "Todo", {
	fg = "#ADD8E6", -- Light Blue foreground (e.g., a bright, noticeable color)
	bg = "NONE", -- No background (transparent, so it blends with line background)
	bold = true, -- Make it bold
	italic = true, -- Make it italic (optional, helps it stand out)
})

-- If you were to use `additional_vim_regex_highlighting = true` with nvim-treesitter,
-- or if you didn't use `todo-comments.nvim`, you might add these specific
-- syntax matches here, but the plugin usually handles this better.
-- Example (if you don't use `todo-comments.nvim` and rely on default Vim syntax):
-- vim.api.nvim_create_autocmd('FileType', {
--   pattern = '*',
--   callback = function()
--     vim.cmd('syntax match Todo "\\<TODO\\>" containedin=@Comment')
--     vim.cmd('syntax match Todo "\\<FIXME\\>" containedin=@Comment')
--   end,
-- })
