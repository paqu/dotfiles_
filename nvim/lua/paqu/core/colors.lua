local M = {}

-- Lista jasnych, wysokokontrastowych schematów
M.themes = {
	"catppuccin-frappe",
	"catppuccin-latte",
	"tokyonight-day", -- jasna wersja Tokyonight
	"rose-pine-dawn", -- jasna wersja Rose-pine
	"gruvbox-light",
	"everforest",
	"PaperColor",
	"github_light",
	"onehalflight",
	"material-lighter",
	"solarized-light",
}

M.current = 1

-- Funkcja ustawiająca konkretny schemat
function M.set(name)
	if name:match("^catppuccin") then
		require("catppuccin").setup({
			flavour = name:gsub("catppuccin%-", ""), -- e.g. frappe
			background = { light = "latte", dark = "mocha" },
		})
	end
	local ok, _ = pcall(vim.cmd, "colorscheme " .. name)
	if not ok then
		vim.notify("Colorscheme " .. name .. " nie znaleziony!", vim.log.levels.WARN)
	else
		vim.notify("Colorscheme: " .. name, vim.log.levels.INFO, { title = "Theme Switcher" })
	end
end

-- Przełączanie na następny schemat
function M.next()
	M.current = (M.current % #M.themes) + 1
	M.set(M.themes[M.current])
end

-- Ustawienie domyślnego schematu po starcie
vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		M.set(M.themes[M.current])
	end,
})

return M
