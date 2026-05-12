return {
	"folke/snacks.nvim",
	dependencies = {
		"echasnovski/mini.icons",
	},
	priority = 1000,
	lazy = false,
	---@type snacks.Config
	opts = {
		animate = { enabled = true },
		dashboard = {
			enabled = true,
			preset = {
				keys = {
					{
						icon = " ",
						key = "f",
						desc = "Find File",
						action = ":lua Snacks.picker.files({ hidden = true, ignored = true })",
					},
					{ icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
					{
						icon = " ",
						key = "g",
						desc = "Find Text",
						action = ":lua Snacks.picker.grep({ hidden = true, ignored = true }",
					},
					{
						icon = " ",
						key = "r",
						desc = "Recent Files",
						action = ":lua Snacks.dashboard.pick('oldfiles')",
					},
					{
						icon = " ",
						key = "c",
						desc = "Config",
						action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
					},
					{ icon = " ", key = "s", desc = "Restore Session", section = "session" },
					{
						icon = "󰒲 ",
						key = "L",
						desc = "Lazy",
						action = ":Lazy",
						enabled = package.loaded.lazy ~= nil,
					},
					{ icon = " ", key = "q", desc = "Quit", action = ":qa" },
				},
			},
		},
		debug = { enabled = true },
		explorer = { enabled = true },
		git = { enabled = true },
		indent = { enabled = true },
		input = { enabled = true },
		lazygit = { enabled = true },
		terminal = { enabled = true },
		picker = {
			enabled = true,
			hidden = true,
			ignored = true,
		},
		notifier = { enabled = true },
		quickfile = { enabled = true },
		rename = { enabled = true },
		scope = { enabled = true },
		scroll = { enabled = true },
		statuscolumn = { enabled = true },
		toggle = { enabled = true },
		util = { enabled = true },
		words = { enabled = true },
	},

	keys = {
		-- buffer
		{
			"<leader>bd",
			function()
				Snacks.bufdelete()
			end,
			desc = "Delete Buffer",
			remap = true,
		},

		-- picker
		{
			"<leader>ff",
			function()
				Snacks.picker.files({ hidden = true, ignored = true })
			end,
			desc = "Picker Snacks File",
			remap = true,
		},

		{
			"<leader>fg",
			function()
				Snacks.picker.grep({ hidden = true, ignored = true })
			end,
			desc = "Picker Snacks Grep",
			remap = true,
		},

		-- explorer
		{
			"<leader>e",
			function()
				Snacks.explorer()
			end,
			desc = "Explorer Snacks",
			remap = true,
		},

		-- notifier
		{
			"<leader>ll",
			function()
				Snacks.notifier.show_history()
			end,
			desc = "Notifier History Snacks",
			remap = true,
		},

		-- lazygit
		{
			"<leader>lg",
			function()
				Snacks.lazygit()
			end,
			desc = "Lazygit",
		},

		-- lazydocker (snacks.terminal で起動)
		{
			"<leader>ld",
			function()
				Snacks.terminal({ "lazydocker" }, { win = { border = "double" } })
			end,
			desc = "Lazydocker",
		},
	},
}
