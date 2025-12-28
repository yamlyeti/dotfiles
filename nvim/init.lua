-- Check if we're running inside VSCode
if vim.g.vscode then
	-- VSCode Neovim integration settings

	-- Set leader key
	vim.g.mapleader = " "
	vim.g.maplocalleader = " "
	vim.keymap.set("n", "<leader>v", ":echo 'Loaded!'<CR>")

	-- Key mappings for VSCode integration
	local function vscode_notify(command)
		return string.format("<Cmd>call VSCodeNotify('%s')<CR>", command)
	end

	-- Navigation mappings
	vim.keymap.set("n", "<C-j>", vscode_notify("workbench.action.navigateDown"), { silent = true })
	vim.keymap.set("n", "<C-k>", vscode_notify("workbench.action.navigateUp"), { silent = true })
	vim.keymap.set("n", "<C-h>", vscode_notify("workbench.action.navigateLeft"), { silent = true })
	vim.keymap.set("n", "<C-l>", vscode_notify("workbench.action.navigateRight"), { silent = true })

	-- File operations
	vim.keymap.set("n", "<leader>ff", vscode_notify("workbench.action.quickOpen"), { silent = true })
	vim.keymap.set("n", "<leader>fg", vscode_notify("workbench.action.findInFiles"), { silent = true })
	vim.keymap.set("n", "<leader>fs", vscode_notify("workbench.action.files.save"), { silent = true })

	-- Editor operations
	vim.keymap.set("n", "<leader>p", vscode_notify("workbench.action.showCommands"), { silent = true })
	vim.keymap.set("n", "gr", vscode_notify("editor.action.goToReferences"), { silent = true })
	vim.keymap.set("n", "gd", vscode_notify("editor.action.revealDefinition"), { silent = true })
	vim.keymap.set("n", "gi", vscode_notify("editor.action.goToImplementation"), { silent = true })
	vim.keymap.set("n", "gh", vscode_notify("editor.action.showHover"), { silent = true })

	-- Comments (handled by VSCode extension)
	vim.keymap.set({ "n", "x" }, "gc", "<Plug>VSCodeCommentary")
	vim.keymap.set("n", "gcc", "<Plug>VSCodeCommentaryLine")

	-- Window management
	vim.keymap.set("n", "<leader>w/", vscode_notify("workbench.action.splitEditorRight"), { silent = true })
	vim.keymap.set("n", "<leader>w-", vscode_notify("workbench.action.splitEditorDown"), { silent = true })
	vim.keymap.set("n", "<leader>wd", vscode_notify("workbench.action.closeActiveEditor"), { silent = true })
vim.g.copilot_no_tab_map = true
else
	-- Regular Neovim configuration (your existing setup)
	require("jbergman.core")
	require("jbergman.lazy")
end

-- Common settings for both VSCode and regular Neovim
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.incsearch = true
vim.opt.hlsearch = true
vim.opt.clipboard = "unnamedplus"
