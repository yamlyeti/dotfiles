return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local conform = require("conform")

		conform.setup({
			formatters_by_ft = {
				javascript = { "prettier" },
				typescript = { "prettier" },
				javascriptreact = { "prettier" },
				typescriptreact = { "prettier" },
				groovy = { "npm-groovy-lint" },
				svelte = { "prettier" },
				css = { "prettier" },
				php = { "intelephense" },
				html = { "prettier" },
				json = { "prettier" },
				yaml = { "prettier" },
				markdown = { "markdown-oxide" },
				graphql = { "prettier" },
				liquid = { "prettier" },
				lua = { "stylua" },
				python = { "ruff" },
				terraform = { "terraformls" },
			},
			format_on_save = {
				lsp_fallback = true,
				async = false,
				timeout_ms = 1000,
			},
		})

		-- 	format_on_save = function(bufnr)
		-- 		-- Disable autoformat on certain filetypes
		-- 		local ignore_filetypes = { "sql", "java" }
		-- 		if vim.tbl_contains(ignore_filetypes, vim.bo[bufnr].filetype) then
		-- 			return
		-- 		end
		-- 		-- Disable with a global or buffer-local variable
		-- 		if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
		-- 			return
		-- 		end
		-- 		-- Disable autoformat for files in a certain path
		-- 		local bufname = vim.api.nvim_buf_get_name(bufnr)
		-- 		if bufname:match("/node_modules/") then
		-- 			return
		-- 		end
		-- 		-- ...additional logic...
		-- 		return { timeout_ms = 500, lsp_format = "fallback" }
		-- 	end,
		-- })
		--
		-- There is a similar affordance for format_after_save, which uses BufWritePost.
		-- This is good for formatters that are too slow to run synchronously.
		-- require("conform").setup({
		-- 	format_after_save = function(bufnr)
		-- 		if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
		-- 			return
		-- 		end
		-- 		-- ...additional logic...
		-- return { lsp_format = "fallback" }
		-- end,
		-- })

		-- 		lsp_format = "fallback",
		-- 		async = true,
		-- 		timeout_ms = 500,
		-- 	},
		-- })
		--
		vim.keymap.set({ "n", "v" }, "<leader>mp", function()
			conform.format({
				lsp_fallback = true,
				async = false,
				timeout_ms = 1000,
			})
		end, { desc = "Format file or range (in visual mode)" })
	end,
}
