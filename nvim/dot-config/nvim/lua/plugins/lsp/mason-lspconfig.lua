return {
	"mason-org/mason-lspconfig.nvim",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		{ "mason-org/mason.nvim", opts = {} },
		"neovim/nvim-lspconfig",
	},
	opts = {
		-- Mason 経由で導入する LSP サーバ。treesitter parser / formatter / linter の対象言語に合わせる。
		ensure_installed = {
			"lua_ls",
			"gopls",
			"pyright",
			"ts_ls",
			"jsonls",
			"yamlls",
			"bashls",
			"dockerls",
			"terraformls",
			"nil_ls",
			"marksman",
		},
		-- automatic_enable = true (default) で vim.lsp.enable() を自動実行
	},
}
