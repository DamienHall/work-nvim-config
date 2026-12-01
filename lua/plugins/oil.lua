return {
  'stevearc/oil.nvim',
  ---@module 'oil'
  opts = {
      float = {
          preview_split = "right"
      },
			view_options = {
				show_hidden = true,
				is_hidden_file = function(name, _)
					local m = name:match("^%.")
					return m ~= nil
				end,
				is_always_hidden = function(name, _)
					local exceptions = {
						".config",
						".env",
						".netrc",
						".github",
						".gitignore",
						".golangci.yml",
						".dockerignore",
					}

					local m = name:match("^%.")

					for _, exception in ipairs(exceptions) do
						if (name == exception) then
							return false
						end
					end

					return m ~= nil
				end,
			},
  },
  -- Optional dependencies
  -- dependencies = { { "echasnovski/mini.icons", opts = {} } },
  dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if prefer nvim-web-devicons
}
