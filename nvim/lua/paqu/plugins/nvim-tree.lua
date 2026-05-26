return {
	"nvim-tree/nvim-tree.lua",
	dependencies = "nvim-tree/nvim-web-devicons",
	config = function()
		local nvimtree = require("nvim-tree")
		local api = require("nvim-tree.api")

		-- recommended settings
		vim.g.loaded_netrw = 1
		vim.g.loaded_netrwPlugin = 1

		-- helper function: open file in new tab with tree
		local function open_file_in_tab_with_tree(node)
			vim.cmd("tabnew") -- open new tab
			api.tree.open() -- open nvim-tree
			api.node.open.edit(node) -- open the selected file
		end

		nvimtree.setup({
			view = {
				width = 35,
				relativenumber = true,
			},
			renderer = {
				indent_markers = { enable = true },
				icons = {
					glyphs = {
						folder = {
							arrow_closed = "",
							arrow_open = "",
						},
					},
				},
			},
			actions = {
				open_file = {
					window_picker = { enable = false },
				},
			},
			filters = { custom = { ".DS_Store" } },
			git = { ignore = false },
			on_attach = function(bufnr)
				local function opts(desc)
					return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
				end

				-- keep default mappings
				api.config.mappings.default_on_attach(bufnr)

				-- override <C-t> to open in new tab with tree
				vim.keymap.set("n", "<C-t>", function()
					local node = api.tree.get_node_under_cursor()
					open_file_in_tab_with_tree(node)
				end, opts("Open in New Tab with Tree"))
			end,
		})

		-- global keymaps for toggling/exploring tree
		local keymap = vim.keymap
		keymap.set("n", "<leader>ee", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle file explorer" })
		keymap.set(
			"n",
			"<leader>ef",
			"<cmd>NvimTreeFindFileToggle<CR>",
			{ desc = "Toggle file explorer on current file" }
		)
		keymap.set("n", "<leader>ec", "<cmd>NvimTreeCollapse<CR>", { desc = "Collapse file explorer" })
		keymap.set("n", "<leader>er", "<cmd>NvimTreeRefresh<CR>", { desc = "Refresh file explorer" })
	end,
}
