return {
	{
		"folke/tokyonight.nvim",
		priority = 1000, -- make sure to load this before all the other start plugins
		config = function()
			-- Your local color variables (if you still need them for on_colors or on_highlights)
			local bg = "#011628"
			local bg_dark = "#011423"
			local bg_highlight = "#143652"
			local bg_search = "#0A64AC"
			local bg_visual = "#275378"
			local fg = "#CBE0F0"
			local fg_dark = "#B4D0E9"
			local fg_gutter = "#627E97"
			local border = "#547998"

			require("tokyonight").setup({
				style = "night", -- Your existing style setting

				on_colors = function(colors) -- Your existing on_colors function
					colors.bg = bg
					colors.bg_dark = bg_dark
					colors.bg_float = bg_dark
					colors.bg_highlight = bg_highlight
					colors.bg_popup = bg_dark
					colors.bg_search = bg_search
					colors.bg_sidebar = bg_dark
					colors.bg_statusline = bg_dark
					colors.bg_visual = bg_visual
					colors.border = border
					colors.fg = fg
					colors.fg_dark = fg_dark
					colors.fg_float = fg
					colors.fg_gutter = fg_gutter
					colors.fg_sidebar = fg_dark
				end, -- Add a comma here if on_highlights is next

				-- THIS IS THE NEW SECTION YOU WOULD ADD:
				on_highlights = function(highlights, palette)
					-- 'highlights' is a table of all highlight groups Tokyonight defines
					-- 'palette' is the Tokyonight color palette (after your on_colors modifications)

					-- Example: Make TodoTODO text brighter magenta and bold
					-- You can use colors from the 'palette' or direct hex codes
					highlights.TodoTODO = { fg = palette.magenta, bold = true }
					-- Or a specific hex color:
					-- highlights.TodoTODO = { fg = "#FF79C6", bold = true }

					-- Example: Make TodoNOTE text a bright green
					highlights.TodoNOTE = { fg = palette.green1 } -- Using a color from Tokyonight's palette
					-- Or a specific hex:
					-- highlights.TodoNOTE = { fg = "#50FA7B" }

					-- Example: Make TodoFIX text distinct
					highlights.TodoFIX = { fg = palette.red, bg = palette.bg_highlight, bold = true }
					-- Or specific hex codes:
					-- highlights.TodoFIX = { fg = "#FF5555", bg = "#3E1E1E", bold = true }

					-- Add any other highlight group overrides here.
					-- For example, if you find out your regular comment color is palette.comment:
					-- highlights.Comment = { fg = palette.comment, italic = true } -- Assuming comments are italic
					-- highlights.TodoTODO = { fg = palette.blue1, italic = false, bold = true } -- Make TODOs different
				end,
				-- No comma needed here if it's the last option in the setup table
			})

			-- load the colorscheme here
			vim.cmd([[colorscheme tokyonight]])
		end,
	},
}
