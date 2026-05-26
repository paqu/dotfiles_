return {
	"kevinhwang91/nvim-ufo",
	dependencies = { "kevinhwang91/promise-async" },
	config = function()
		-- Basic fold settings
		vim.o.foldcolumn = "1" -- Show fold column
		vim.o.foldlevel = 99 -- Open all folds by default
		vim.o.foldlevelstart = 99
		vim.o.foldenable = true
		vim.o.foldmethod = "expr"
		vim.o.foldexpr = "nvim_treesitter#foldexpr()"

		-- Keymaps for folding
		vim.keymap.set("n", "zR", require("ufo").openAllFolds) -- Open all folds
		vim.keymap.set("n", "zM", require("ufo").closeAllFolds) -- Close all folds
		vim.keymap.set("n", "K", function() -- Peek folded lines
			local winid = require("ufo").peekFoldedLinesUnderCursor()
			if not winid then
				vim.lsp.buf.hover()
			end
		end)

		-- Optional: configure provider selector
		require("ufo").setup({
			provider_selector = function(_, filetype, buftype)
				return { "treesitter", "indent" }
			end,
		})
	end,
}
