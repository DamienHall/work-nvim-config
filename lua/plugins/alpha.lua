return {
	"goolord/alpha-nvim",
	dependencies = {
		"nvim-tree/nvim-web-devicons",
		"nhattVim/alpha-ascii.nvim",
		opts = {
			header = "random",
			user_path = vim.fn.stdpath("config") .. "/ascii",
		}
	},
	config = function()
		local alpha = require("alpha")
		local dashboard = require("alpha.themes.dashboard")

		local logo = [[
		_-==-_
	 {,-=.  ^=, ,-===--,.
 ,^=_.,.}O	.:=___		_l
  ^-,__-^=-*,xX*=.,__.,/
		-=^	_-=^		^=-_	^=-_
		]]

		dashboard.section.header.val = vim.split(logo, "\n")

		dashboard.section.buttons.val = {
			dashboard.button("SPC o",   " " .. "	> Open Oil", "<cmd>Oil --float <CR>"),
			dashboard.button("SPC f f", " " .. "	> Find file", "<cmd>Telescope find_files<CR>"),
			dashboard.button("SPC f g", " " .. "	> Grep in file", "<cmd>Telescope live_grep<CR>"),
			dashboard.button("e", " " .. " > New file", "<cmd>ene <BAR> startinsert <CR>"),
			dashboard.button("c", " " .. " > Config",          "<cmd>Oil --float ~/.config/nvim <cr>"),
			dashboard.button("r", " " .. " > Recent files", "<cmd>Telescope oldfiles<CR>"),
			dashboard.button("q", " " .. " > Quit NVIM", "<cmd>qa<CR>"),
		}

		vim.api.nvim_create_autocmd("User", {
			once = true,
			pattern = "LazyVimStarted",
			callback = function()
				local stats = require("lazy").stats()
				local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)
				dashboard.section.footer.val = {
					" ",
					" Loaded " .. stats.loaded .. "/" .. stats.count .. " plugins  in " .. ms .. " ms ",
				}
				pcall(vim.cmd.AlphaRedraw)
			end,
		})

		alpha.setup(dashboard.opts)
	end
}
