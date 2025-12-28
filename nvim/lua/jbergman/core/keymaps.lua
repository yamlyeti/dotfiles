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
keymap.set("n", "<leader>qq", ":q<CR>", { desc = "Quit" })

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

keymap.set("n", "<leader>tn", "<cmd>tabnew<CR>", { desc = "Open new tab" }) -- open new tab
keymap.set("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "Open current buffer in new tab" }) --  move current buffer to new tab

-- Obsidian
keymap.set("n", "<leader>ows", "<cmd>ObsidianWorkspace<CR>", { desc = "Choose Obsidian Workspace" })
keymap.set("n", "<leader>oss", "<cmd>ObsidianSearch<CR>", { desc = "Search Obsidian" })
keymap.set("n", "<leader>one", "<cmd>ObsidianNew<CR>", { desc = "New Obsidian File" })
keymap.set("n", "<leader>oto", "<cmd>ObsidianToday<CR>", { desc = "Open Obsidian Today File" })
keymap.set("n", "<leader>otm", "<cmd>ObsidianTomorrow<CR>", { desc = "Open Obsidian Tomorrow Note" })
keymap.set("n", "<leader>oty", "<cmd>ObsidianYesterday<CR>", { desc = "Open Obsidian Yesterday" })
keymap.set("n", "<leader>oda", "<cmd>ObsidianDailies<CR>", { desc = "Open Obsidian Dailies Search" })
keymap.set("n", "<leader>tag", "<cmd>ObsidianTags<CR>", { desc = "Search by Obsidian Tags" })
keymap.set("n", "<leader>tmp", "<cmd>ObsidianTemplate<CR>", { desc = "Insert Obsidian Template" })
keymap.set("n", "<leader>ntp", "<cmd>ObsidianNewFromTemplate<CR>", { desc = "New Obsidian file from template " })

-- Lazy
keymap.set("n", "<leader>zz", "<cmd>Lazy<CR>", { desc = "Load Lazy UI" })

-- Mason
keymap.set("n", "<leader>ma", "<cmd>Mason<CR>", { desc = "Load Mason UI" })

--Jira
keymap.set("n", "<leader>jv", "<cmd>Jira issue view <cr>", { desc = "View Jira issue" })

-- Telescope
keymap.set("n", "<leader>tb", "<cmd>Telescope buffers <cr>", { desc = "Open Telescope Buffers" })
keymap.set("n", "<leader>tj", "<cmd>Telescope jumplist <cr>", { desc = "Open Telescope Jump List" })
keymap.set("n", "<leader>tgs", "<cmd>Telescope git_stash <cr>", { desc = "Telescope git Stash" })
keymap.set("n", "<leader>tgt", "<cmd>Telescope git_status <cr>", { desc = "Telescope git Status" })
keymap.set("n", "<leader>tgb", "<cmd>Telescope git_branches <cr>", { desc = "Telescope git Branches" })
keymap.set("n", "<leader>tof", "<cmd>Telescope oldfiles <cr>", { desc = "Telescope file history" })
keymap.set("n", "<leader>tk", "<cmd>Telescope marks <cr>", { desc = "Telescope marks" })
keymap.set("n", "<leader>tr", "<cmd>Telescope registers <cr>", { desc = "Telescope registers" })
keymap.set("n", "<leader>tsp", "<cmd>Telescope spell_suggest <cr>", { desc = "Telescope Spelling" })
keymap.set("n", "<leader>tp", "<cmd>Telescope planets <cr>", { desc = "PLANETS!!" })
keymap.set("n", "<leader>tsl", "<cmd>Telescope session-lens <cr>", { desc = "Telescope Sessions" })
keymap.set("n", "<leader>tlg", "<cmd>Telescope live_grep <cr>", { desc = "Telescope Live Grep" })

-- Buffer
keymap.set("n", "<leader>b1", "<cmd>BufferGoto 1 <cr>", { desc = "Goto Buffer 1" })
keymap.set("n", "<leader>b2", "<cmd>BufferGoto 2 <cr>", { desc = "Goto Buffer 2" })
keymap.set("n", "<leader>b3", "<cmd>BufferGoto 3 <cr>", { desc = "Goto Buffer 3" })
keymap.set("n", "<leader>b4", "<cmd>BufferGoto 4 <cr>", { desc = "Goto Buffer 4" })
keymap.set("n", "<leader>b5", "<cmd>BufferGoto 5 <cr>", { desc = "Goto Buffer 5" })
keymap.set("n", "<leader>b6", "<cmd>BufferGoto 6 <cr>", { desc = "Goto Buffer 6" })
keymap.set("n", "<leader>b7", "<cmd>BufferGoto 7 <cr>", { desc = "Goto Buffer 7" })
keymap.set("n", "<leader>b8", "<cmd>BufferGoto 8 <cr>", { desc = "Goto Buffer 8" })
keymap.set("n", "<leader>b9", "<cmd>BufferGoto 9 <cr>", { desc = "Goto Buffer 9" })
keymap.set("n", "<leader>b0", "<cmd>BufferGoto 0 <cr>", { desc = "Goto Buffer 0" })
keymap.set("n", "<leader>bf", "<cmd>BufferFirst  <cr>", { desc = "Goto First Buffer" })
keymap.set("n", "<leader>bl", "<cmd>BufferLast <cr>", { desc = "Goto Last Buffer" })
keymap.set("n", "<leader>bp", "<cmd>BufferPin <cr>", { desc = "Pin Buffer" })
keymap.set("n", "<leader>bc", "<cmd>BufferClose <cr>", { desc = "Close Buffer" })
keymap.set("n", "<leader>bn", "<cmd>BufferNext <cr>", { desc = "Next Buffer" })
keymap.set("n", "<leader>bv", "<cmd>BufferPrevious <cr>", { desc = "Previous Buffer" })
keymap.set("n", "<leader>ba", "<cmd>BufferCloseAllButCurrent <cr>", { desc = "Close all buffers but current" })
keymap.set("n", "<leader>br", "<cmd>BufferCloseBuffersRight <cr>", { desc = "Close all buffers to the right" })
keymap.set("n", "<leader>be", "<cmd>BufferCloseBuffersLeft <cr>", { desc = "Close all buffers to the left" })
keymap.set("n", "<leader>bz", "<cmd>enew <cr>", { desc = "New Empty Buffer" })

-- Dashboard
keymap.set("n", "<leader>aa", "<cmd>Alpha <cr>", { desc = "Open Neovim dashboard" })
keymap.set("n", "<leader>rf", "<cmd>e! <cr>", { desc = "Reload file" })

-- Oil
keymap.set("n", "-", "<cmd>Oil<CR>", { desc = "Open Oil File Explorer" })

-- Ruby
keymap.set("n", "<leader>rr", "<cmd>!ruby %<CR>", { desc = "Run Ruby File" })

-- Python
keymap.set("n", "<leader>rp", "<cmd>!python %<CR>", { desc = "Run Python File" })

-- Ansible
keymap.set("n", "<leader>ra", "<cmd>!ansible-playbook %<CR>", { desc = "Run Ansible File" })

-- Typr
keymap.set("n", "<leader>ty", "<cmd>Typr<CR>", { desc = "Typr typing" })
keymap.set("n", "<leader>tys", "<cmd>TyprStats<CR>", { desc = "Typr Stats" })

-- Gemini
keymap.set("n", "<leader>gc", ":GeminiChat ", { desc = "Gemini Chat" })
keymap.set("n", "<leader>gr", ":GeminiCodeReview", { desc = "Gemini Code Review" })

-- Markdown Preview
keymap.set("n", "<leader>mdp", ":MarkdownPreview<cr>", { desc = "Markdown Preview" })
keymap.set("n", "<leader>mds", ":MarkdownPreviewStop<cr>", { desc = "Stop Markdown Preview" })

-- Floaterm
keymap.set("n", "<leader>fo", ":FloatermToggle<cr>", { desc = "Toggle Floaterm" })

-- Octo
keymap.set("n", "<leader>oil", ":Octo issue list<cr>", { desc = "Octo List Issues" })
keymap.set("n", "<leader>oac", ":Octo comment add <cr>", { desc = "Add Issue Comment" })
-- keymap.set("n", "<leader>oie", ":Octo issue edit<cr>", { desc = "Octo Edit Issue" })
keymap.set("n", "<leader>ois", ":Octo issue search<cr>", { desc = "Octo Issue Search" })
keymap.set("n", "<leader>opl", ":Octo pr list<cr>", { desc = "Octo List pr" })
keymap.set("n", "<leader>oib", ":Octo issue browser<cr>", { desc = "Octo open issue in browser" })
keymap.set("n", "<leader>opb", ":Octo pr browser<cr>", { desc = "Octo open pr in browser" })
keymap.set(
	"n",
	"<leader>omi",
	":Octo search is:issue assignee:jbergman-oddball state:open<cr>",
	{ desc = "Octo List My Open Issues" }
)
keymap.set(
	"n",
	"<leader>omp",
	":Octo search is:pr author:jbergman-oddball state:open<cr>",
	{ desc = "Octo List My Open PRs" }
)

-- Github CoPilot
keymap.set("n", "<leader>cpc", ":CopilotChat ", { desc = "Chat with CoPilot" })
keymap.set("n", "<leader>cpm", ":CopilotChatModels<cr>", { desc = "CoPilot Models" })
