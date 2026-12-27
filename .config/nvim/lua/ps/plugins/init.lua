return {
	-- {{{ psmdc.nvim
	{
		"ValenTheRed/psmdc.nvim",
		config = function()
			require("psmdc").setup {
				transparent_bg = false,
				dev = false,
			}
			vim.cmd.colorscheme("psmdc_dark")
		end,
		priority = 1000,
		branch = "nvim-v0.12.2",
		-- dir = "~/repo/psmdc.nvim",
		dev = false,
	}, -- }}}
	"tpope/vim-fugitive",
	"tpope/vim-surround",
	"tpope/vim-repeat",
	"tpope/vim-dispatch",
	"danro/rename.vim",
	"godlygeek/tabular",
	"Vimjas/vim-python-pep8-indent",
	"wlangstroth/vim-racket",
	"nvim-tree/nvim-web-devicons",
	-- {{{ oil.nvm
	{
		"stevearc/oil.nvim",
		config = function()
			require("oil").setup {
				default_file_explorer = true,
				buf_options = {
					buflisted = false,
					bufhidden = "hide",
				},
				columns = {
					"icon",
				},
				keymaps = {
					["<C-h>"] = false,
					["<C-c>"] = false,
					["<C-l>"] = false,
					["<C-p>"] = "actions.select_vsplit",
					["<C-s>"] = "actions.select_split",
					["<C-t>"] = "actions.select_tab",
					["<C-a>"] = "actions.preview",
					["<C-q>"] = "actions.close",
					["<C-r>"] = "actions.refresh",
				},
			}
		end,
	}, -- }}}
	-- {{{ nvim-colorizer.lua
	{
		"catgoose/nvim-colorizer.lua",
		event = "BufReadPre",
		opts = {}, -- set to setup table
	},       -- }}}
	-- {{{ indent-blankline.nvim
	{
		"lukas-reineke/indent-blankline.nvim",
		config = function()
			require("ibl").setup {
				indent = { char = "│" },
				scope = { enabled = true, show_start = false },
			}
		end,
	}, -- }}}
	-- {{{ nvim-ts-autotag
	{
		"windwp/nvim-ts-autotag",
		config = function()
			require("nvim-ts-autotag").setup {
				opt = {
					enable = true,
					enable_rename = true,
					enable_close = false,
					enable_close_on_slash = false,
				}
			}
		end,
		dependencies = { "nvim-treesitter/nvim-treesitter" },
	}, --}}}
	-- {{{ nvim-treesitter
	{
		"nvim-treesitter/nvim-treesitter",
		config = function()
			local lang_list = {
				'jsx', 'tsx', 'javascript',
				'typescript', 'python', 'go',
				'html', 'bash', 'sql', 'comment', 'cpp',
				'rust', 'json',
			}
			require('nvim-treesitter').install(lang_list)
			vim.api.nvim_create_autocmd('FileType', {
				pattern = vim.list_extend(
					{ 'javascriptreact', 'typescriptreact' }, lang_list
				),
				callback = function()
					-- syntax highlighting, provided by Neovim
					vim.treesitter.start()
					-- folds, provided by Neovim
					vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
					-- indentation, provided by nvim-treesitter
					vim.bo.indentexpr =
					"v:lua.require'nvim-treesitter'.indentexpr()"
				end,
			})
		end,
		lazy = false,
		dependencies = "JoosepAlviste/nvim-ts-context-commentstring",
		branch = "main",
		build = ":TSUpdate",
	}, --}}}
	-- {{{ L3MON4D3/LuaSnip
	-- GUIDE: https://www.ejmastnak.com/tutorials/vim-latex/luasnip/
	{
		"L3MON4D3/LuaSnip",
		config = function()
			local ls = require("luasnip")
			ls.setup {
				enable_autosnippets = true,
			}
			ls.filetype_extend("typescriptreact", { "typescript" })
			vim.keymap.set({ "i", "s" }, "<C-L>", function()
				ls.jump(1)
			end, { silent = true })
			vim.keymap.set({ "i", "s" }, "<C-h>", function()
				ls.jump(-1)
			end, { silent = true })
		end,
	}, -- }}}
	-- {{{ auto-pairs
	{
		"LunarWatcher/auto-pairs",
		config = function()
			vim.g.AutoPairsPrefix = "<M-x>"
			vim.g.AutoPairsMapBS = true
			vim.g.AutoPairsMultilineBackspace = true
			vim.g.AutoPairs = vim.fn["autopairs#AutoPairsDefine"] {
				-- NOTE: the closing pair is not inserted when inserting the
				-- opening pair using digraph. This may be because inserting
				-- digraph is just a just special case of i_CTRL-V. See `:h
				-- digraph`, `:h autopairs-troubleshooting-general`, and
				-- `:h i_CTRL-V`.
				--
				-- However, the above limitation is only for insertion, not for
				-- deletion.
				{ open = "“", close = "”" },
				{ open = "‘", close = "’" },
			}
		end,
	}, -- }}}
	"mfussenegger/nvim-jdtls",
	-- {{{ atone.nvim
	{
		"XXiaoA/atone.nvim",
		cmd = "Atone",
		opts = {}, -- your configuration here
	},
	-- }}}
	-- {{{ render-markdown.nvim
	{
		'MeanderingProgrammer/render-markdown.nvim',
		dependencies = { 'nvim-treesitter/nvim-treesitter' }, -- if you use the mini.nvim suite
		-- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.nvim' }, -- if you use the mini.nvim suite
		-- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.icons' },        -- if you use standalone mini plugins
		-- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
		---@module 'render-markdown'
		---@type render.md.UserConfig
		opts = {},
	},
	-- }}}
	-- {{{ vim-sleuth
	{
		"tpope/vim-sleuth",
		ft = { "json" },
	},
	-- }}}
}
-- vim: set fdm=marker fdl=0:
