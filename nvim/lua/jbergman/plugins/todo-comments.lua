return {
	"folke/todo-comments.nvim",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = { "nvim-lua/plenary.nvim" },
	opts = {
		signs = true, -- show icons in the signs column
		sign_priority = 8, -- sign priority
		keywords = {
			FIX = {
				icon = " ",
				color = "error",
				alt = { "FIXME", "BUG", "FIXIT", "ISSUE" },
			},
			TODO = { icon = " ", color = "info" },
			HACK = { icon = " ", color = "warning" },
			WARN = { icon = " ", color = "warning", alt = { "WARNING", "XXX" } },
			PERF = { icon = " ", color = "default", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
			NOTE = { icon = " ", color = "hint", alt = { "INFO" } },
			TEST = { icon = "⏲ ", color = "test", alt = { "TESTING", "PASSED", "FAILED" } },
		},
		-- gui_style = {
		--   fg = "NONE",
		--   bg = "NONE",
		-- },
		-- merge_keywords = true, -- when true, custom keywords will be merged with the defaults
		-- highlight = {
		--   multiline = true, -- enable multiline todo comments
		--   multiline_pattern = "^.", -- lua pattern to match the next multiline from the start of the matched keyword
		--   multiline_context = 10, -- extra lines that will be re-evaluated when changing a line
		--   before = "", -- "fg" or "bg" or empty
		--   keyword = "wide", -- "fg", "bg", "wide", "wide_bg", "wide_fg" or empty
		--   after = "fg", -- "fg" or "bg" or empty
		--   pattern = [[\b(KEYWORDS)\b]], -- pattern or table of patterns, used for highlighting (vim regex)
		--                               -- This pattern already allows keyword highlighting without a colon.
		--   comments_only = true, -- uses treesitter to match keywords in comments only
		--   max_line_len = 400, -- ignore lines longer than this
		--   exclude = {}, -- list of file types to exclude highlighting
		-- },
		colors = {
			error = { "DiagnosticError", "ErrorMsg", "#DC2626" },
			warning = { "DiagnosticWarn", "WarningMsg", "#FBBF24" },
			info = { "DiagnosticInfo", "#2563EB" }, -- This is likely providing your "light blue" for TODO
			hint = { "DiagnosticHint", "#10B981" },
			default = { "Identifier", "#7C3AED" },
			test = { "Identifier", "#FF00FF" },
		},
		search = {
			command = "rg",
			args = {
				"--color=never",
				"--no-heading",
				"--with-filename",
				"--line-number",
				"--column",
			},
			-- Updated pattern to make the colon optional for search and include the rest of the line
			pattern = [[\b(KEYWORDS)\b.*]],
		},
	},
	config = function(_, opts)
		-- Ensure the plugin is required before accessing it
		local todo_comments_status, todo_comments = pcall(require, "todo-comments")
		if not todo_comments_status then
			vim.notify("Failed to load todo-comments: " .. tostring(todo_comments), vim.log.levels.ERROR)
			return
		end

		todo_comments.setup(opts)

		-- Set keymaps
		local keymap = vim.keymap
		keymap.set("n", "]t", function()
			todo_comments.jump_next()
		end, { desc = "Next todo comment" })

		keymap.set("n", "[t", function()
			todo_comments.jump_prev()
		end, { desc = "Previous todo comment" })
	end,
}
