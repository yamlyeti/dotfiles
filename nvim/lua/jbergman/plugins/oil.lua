return {
	"stevearc/oil.nvim",
	opts = {
		view_options = {
			show_hidden = true, -- This enables showing hidden files by default
		},
	},
	dependencies = { "nvim-tree/nvim-web-devicons" }, -- Optional, for icons
	config = function(_, opts)
		require("oil").setup(opts) -- Apply the configuration
	end,
}
