return {
	"mfussenegger/nvim-lint",
	event = { "BufReadPre", "BufNewFile" },

	-- nvim-lint has no setup function, so manually set up,
	config = function()
		local lint = require("lint")

		lint.linters_by_ft = {
			python = { "ruff" },
			dockerfile = { "hadolint" },
			markdown = { "markdownlint-cli2" },
			go = { "golangcilint" },
			json = { "eslint_d" },
			jsonc = { "eslint_d" },
		}

		local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })

		vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
			group = lint_augroup,
			callback = function()
				lint.try_lint()
			end,
		})
	end,
}
