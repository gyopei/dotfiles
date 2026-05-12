return {
	"rachartier/tiny-inline-diagnostic.nvim",
	event = "VeryLazy",
	opts = {
		preset = "ghost",
		enable_on_insert = false,
		options = {
			format = function(diagnostic)
				return string.format("%s (%s) [%s])", diagnostic.message, diagnostic.source, diagnostic.code)
			end,
		},
	},
}
