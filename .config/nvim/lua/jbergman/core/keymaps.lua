-- set leader key to space
vim.g.mapleader = " "

local keymap = vim.keymap -- for conciseness

vim.opt.conceallevel = 2
---------------------
-- General Keymaps -------------------

-- use jk to exit insert mode
keymap.set("i", "jk", "<ESC>", { desc = "Exit insert mode with jk" })

-- clear search highlights
keymap.set("n", "<leader>nh", ":nohl<CR>", { desc = "Clear search highlights" })
keymap.set("n", "<leader>ww", ":w<CR>", { desc = "Save the current file" })
keymap.set("n", "<leader>qa", ":qa<CR>", { desc = "Quit and close all files without saving" })
keymap.set("n", "<leader>q", ":x<CR>", { desc = "Save and Close" })
keymap.set("n", "<leader>x", ":q<CR>", { desc = "Quit" })

-- delete single character without copying into register
-- keymap.set("n", "x", '"_x')

-- increment/decrement numbers
keymap.set("n", "<leader>+", "<C-a>", { desc = "Increment number" }) -- increment
keymap.set("n", "<leader>-", "<C-x>", { desc = "Decrement number" }) -- decrement

-- window management
keymap.set("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" }) -- split window vertically
keymap.set("n", "<leader>sh", "<C-w>s", { desc = "Split window horizontally" }) -- split window horizontally
keymap.set("n", "<leader>se", "<C-w>=", { desc = "Make splits equal size" }) -- make split windows equal width & height
keymap.set("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" }) -- close current split window

keymap.set("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Open new tab" }) -- open new tab
keymap.set("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Close current tab" }) -- close current tab
keymap.set("n", "<leader>tn", "<cmd>tabn<CR>", { desc = "Go to next tab" }) --  go to next tab
keymap.set("n", "<leader>tp", "<cmd>tabp<CR>", { desc = "Go to previous tab" }) --  go to previous tab
keymap.set("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "Open current buffer in new tab" }) --  move current buffer to new tab

-- Obsidian
keymap.set("n", "<leader>ow", "<cmd>ObsidianWorkspace<CR>", { desc = "Choose Obsidian Workspace" })
keymap.set("n", "<leader>os", "<cmd>ObsidianSearch<CR>", { desc = "Search Obsidian" })
keymap.set("n", "<leader>on", "<cmd>ObsidianNew<CR>", { desc = "New Obsidian File" })
keymap.set("n", "<leader>ot", "<cmd>ObsidianToday<CR>", { desc = "Open Obsidian Today File" })
keymap.set("n", "<leader>oo", "<cmd>ObsidianTomorrow<CR>", { desc = "Open Obsidian Tomorrow Note" })
keymap.set("n", "<leader>oy", "<cmd>ObsidianYesterday<CR>", { desc = "Open Obsidian Yesterday" })
keymap.set("n", "<leader>od", "<cmd>ObsidianDailies<CR>", { desc = "Open Obsidian Dailies Search" })
keymap.set("n", "<leader>ta", "<cmd>ObsidianTags<CR>", { desc = "Search by Obsidian Tags" })
keymap.set("n", "<leader>tm", "<cmd>ObsidianTemplate<CR>", { desc = "Insert Obsidian Template" })
keymap.set("n", "<leader>nt", "<cmd>ObsidianNewFromTemplate<CR>", { desc = "New Obsidian file from template " })

-- Lazy
keymap.set("n", "<leader>zz", "<cmd>Lazy<CR>", { desc = "Load Lazy UI" })

-- Mason
keymap.set("n", "<leader>ma", "<cmd>Mason<CR>", { desc = "Load Mason UI" })
