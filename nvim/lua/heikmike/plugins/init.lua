return {
	{
		"rose-pine/neovim",
	},
	{
		"stevearc/conform.nvim",
		opts = {},
		config = function()
			require("heikmike.plugins.configurations.conform")
		end,
	},
	{
		"folke/snacks.nvim",
	},
	{
		"mason-org/mason.nvim",
		opts = {},
		config = function()
			require("heikmike.plugins.configurations.mason")
		end,
	},
	{
		"nvim-neorg/neorg",
		dependencies = {
			"nvim-neorg/tree-sitter-norg",
			"nvim-neorg/tree-sitter-norg-meta",
		},
		lazy = false, -- Disable lazy loading as some `lazy.nvim` distributions set `lazy = true` by default
		version = "*", -- Pin Neorg to the latest stable release
		config = function()
			require("heikmike.plugins.configurations.neorg")
		end,
	},
	{
		"stevearc/oil.nvim",
		---@module 'oil'
		---@type oil.SetupOpts
		opts = {},
		-- Optional dependencies
		dependencies = { { "nvim-mini/mini.icons", opts = {} } },
		-- dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
		-- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
		lazy = false,
		config = function()
			require("heikmike.plugins.configurations.oil")
		end,
	},
	{
		"rebelot/kanagawa.nvim",
		config = function()
			require("heikmike.plugins.configurations.kanagawa")
		end,
	},
	{ "mfussenegger/nvim-jdtls" },
	{
		"rachartier/tiny-inline-diagnostic.nvim",
		event = "VeryLazy", -- Or `LspAttach`
		priority = 1000, -- needs to be loaded in first
		config = function()
			require("heikmike.plugins.configurations.tiny-inline-diagnostic")
		end,
	},
	{
		"rcarriga/nvim-dap-ui",
		dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
		config = function()
			require("heikmike.plugins.configurations.dapui")
		end,
	},
	{
		"folke/lazydev.nvim",
		ft = "lua",
	},
	{ "RRethy/base16-nvim" },
	{
		"hedyhli/outline.nvim",
		config = function()
			require("heikmike.plugins.configurations.outline")
		end,
	},
	{
		"ThePrimeagen/harpoon",
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			require("heikmike.plugins.configurations.harpoon")
		end,
	},
	{
		"leoluz/nvim-dap-go",
		config = function()
			require("heikmike.plugins.configurations.dap-go")
		end,
	},
	{
		"mfussenegger/nvim-lint",
		config = function()
			require("heikmike.plugins.configurations.lint")
		end,
	},
	{
		"github/copilot.vim",
		config = function()
			vim.api.nvim_command("source $HOME/.config/nvim/lua/heikmike/plugins/configurations/copilot.vim")
		end,
	},
	{ "MunifTanjim/nui.nvim" },
	{ "nvim-tree/nvim-web-devicons" },
	{
		"goolord/alpha-nvim",
		config = function()
			require("heikmike.plugins.configurations.alpha")
		end,
	},
	{
		"mfussenegger/nvim-dap",
	},
	{ "jiangmiao/auto-pairs" },
	{
		"nvim-lualine/lualine.nvim",
		config = function()
			require("heikmike.plugins.configurations.lualine")
		end,
	},
	{
		"tpope/vim-fugitive",
		config = function()
			require("heikmike.plugins.configurations.fugitive")
		end,
	},
	{ "tpope/vim-surround" },
	{ "Pocco81/auto-save.nvim" },
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			require("heikmike.plugins.configurations.treesitter")
		end,
	},
	{
		"lervag/vimtex",
		config = function()
			vim.api.nvim_command("source $HOME/.config/nvim/lua/heikmike/plugins/configurations/vimtex.vim")
		end,
	},
	{
		"nvim-telescope/telescope.nvim",
		dependencies = {
			"nvim-telescope/telescope-dap.nvim",
			"nvim-telescope/telescope-ui-select.nvim",
		},
		config = function()
			require("heikmike.plugins.configurations.telescope")
		end,
	},
	{ "neovim/nvim-lspconfig" }, -- Required
	{ "williamboman/mason.nvim" }, -- Optional
	{ "williamboman/mason-lspconfig.nvim" }, -- Optional

	-- Autocompletion
	{
		"hrsh7th/nvim-cmp",
		config = function()
			require("heikmike.plugins.configurations.cmp")
		end,
	}, -- Required
	{ "hrsh7th/cmp-vsnip" },
	{ "hrsh7th/vim-vsnip" },
	{ "hrsh7th/cmp-nvim-lsp" }, -- Required
	{ "hrsh7th/cmp-buffer" }, -- Optional
	{ "hrsh7th/cmp-path" }, -- Optional
	{ "saadparwaiz1/cmp_luasnip" }, -- Optional
	{ "hrsh7th/cmp-nvim-lua" }, -- Optional
	{ "onsails/lspkind.nvim" }, -- Optional

	-- Snippets
	{ "L3MON4D3/LuaSnip" }, -- Required
	{ "rafamadriz/friendly-snippets" }, -- Optional

	{
		"folke/todo-comments.nvim",
		config = function()
			require("heikmike.plugins.configurations.todo-comments")
		end,
	},
	{
		"numToStr/Comment.nvim",
		config = function()
			require("heikmike.plugins.configurations.comment")
		end,
	},
}
