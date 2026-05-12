return {
	"stevearc/conform.nvim",
	opts = {
		default_format_opts = {
			lsp_format = "fallback",
			timeout_ms = 500,
		},
		format_on_save = true,
		formatters_by_ft = {
			python = { "ruff" },
			yaml = { "prettier" },
			json = { "prettier" },
			jsonc = { "prettier" },
			lua = { "stylua" },
			zsh = { "beautysh" },
			markdown = { "prettier" },
			go = { "gofmt", "goimports" },
			nix = { "alejandra" },
		},
	},
}
