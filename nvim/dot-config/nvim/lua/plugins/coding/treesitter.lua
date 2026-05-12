-- nvim-treesitter は 2026-04-03 に upstream がアーカイブされた。
-- main ブランチのリライト版を使用しているが、今後の更新は無いため pin する。
return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	pin = true,
	lazy = false,
	build = ":TSUpdate",

	config = function()
		local ts = require("nvim-treesitter")
		ts.setup({
			-- Directory to install parsers and queries to (prepended to `runtimepath` to have priority)
			install_dir = vim.fn.stdpath("data") .. "/site",
		})

		-- 初回設定の際にコメントアウトする(起動時、毎回表示されるのが気になるので)
		ts.install({
			"bash",
			"c",
			"diff",
			"dockerfile",
			"go",
			"html",
			"javascript",
			"jsdoc",
			"json",
			"lua",
			"luadoc",
			"luap",
			"markdown",
			"markdown_inline",
			"printf",
			"python",
			"query",
			"regex",
			"toml",
			"terraform",
			"tsx",
			"typescript",
			"vim",
			"vimdoc",
			"xml",
			"yaml",
		})

		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("vim-treesitter-start", {}),
			callback = function(ctx)
				pcall(vim.treesitter.start)
			end,
		})
	end,
}
