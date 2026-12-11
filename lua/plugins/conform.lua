return {
	{
		"stevearc/conform.nvim",
		opts = {
			notify_on_error = true,
			formatters = {
				xmlformatter = {
					command = "xmlformatter",
					args = { "--indentation", "2" },
					stdin = true,
				},
				-- Only where the project has an ESLint config; elsewhere conform
				-- finds no formatter and falls back to the LSP (vue_ls / vtsls).
				eslint_d = {
					condition = function(_, ctx)
						return vim.fs.find(
							{ "eslint.config.js", "eslint.config.mjs", "eslint.config.cjs", "eslint.config.ts" },
							{ path = ctx.dirname, upward = true }
						)[1] ~= nil
					end,
				},
			},
			formatters_by_ft = {
				xml = { "xmlformatter" },
				vue = { "eslint_d" },
				typescript = { "eslint_d" },
				javascript = { "eslint_d" },
			},
		},
	},
}
