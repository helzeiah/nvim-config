return {
	{
		"stevearc/conform.nvim",
		opts = {
			formatters_by_ft = {
				python = { "ruff_format" },
				cpp = { "clang-format" },
				c = { "clang-format" },
				javascript = { "prettier" },
				typescript = { "prettier" },
				lua = { "stylua" },
                json = { "jq" },
			},
			format_on_save = function(bufnr)
				if vim.g.disable_autoformat then
					return false
				end
				return {
					timeout_ms = 1000,
					lsp_fallback = true,
				}
			end,
		},
        config = function(_, opts)
            require("conform").setup(opts)
            vim.keymap.set("n", "<leader>fm", function()
                require("conform").format({async = true, lsp_fallback = true})
            end, { desc = "[F]or[M]at buffer"})
        end,
	},
}
