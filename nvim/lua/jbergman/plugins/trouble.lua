return {
	"folke/trouble.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons", "folke/todo-comments.nvim" },
	cmd = { "Trouble", "TroubleToggle", "TroubleClose", "TroubleRefresh" }, -- For manual commands
	opts = {
		use_diagnostic_signs = true, -- default is false
	},
	keys = {
		{ "<leader>xx", "<cmd>TroubleToggle<cr>", desc = "Diagnostics (Trouble)" },
		{
			"<leader>xt",
			function()
				require("trouble").toggle("todo")
			end,
			desc = "Todo Comments (Trouble)",
		},
		{ "<leader>xL", "<cmd>TroubleToggle loclist<cr>", desc = "Location List (Trouble)" },
		{ "<leader>xQ", "<cmd>TroubleToggle quickfix<cr>", desc = "Quickfix List (Trouble)" },
		{ "gR", "<cmd>Trouble lsp_references<cr>", desc = "LSP References (Trouble)" },
	},
	config = function(_, opts)
		require("trouble").setup(opts)
	end,
}
