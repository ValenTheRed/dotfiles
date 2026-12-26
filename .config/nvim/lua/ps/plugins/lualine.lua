local use_winbar = true

local statusline = { active = {}, inactive = {} }
local winbar = {}

-- remove dafault components
for _, v in ipairs { "a", "b", "c", "x", "y", "z" } do
	local section = string.format("lualine_%s", v)
	statusline.active[section] = {}
	statusline.inactive[section] = {}
end

local winwidth = vim.fn.winwidth

-- Insert component at section {a, b, c, x, y, z}
local function insert(section, component)
	local section = string.format("lualine_%s", section)
	table.insert(statusline.active[section], component)
end

-- FileInfo consists of [buftype icon][space][file path][space][file status flags]
local FileInfo = {}

FileInfo.icon = function(type)
	local buftypes = {
		file = { full = "", outline = "" },
		terminal = { full = "", outline = "" },
		oil = { full = "", outline = "" },
		netrw = { full = "󰡰", outline = "󰲁" }, -- "󰒍"
		help = { full = "󰠩", outline = "󰠩" },
		checkhealth = { full = "󱙣", outline = "󱙤" }, -- "" "♥"
		nofile = { full = "", outline = "" },
	}
	return function()
		local filetype = vim.bo.filetype
		local icon = buftypes.file
		if filetype == "netrw" then
			icon = buftypes.netrw
		elseif filetype == "oil" then
			icon = buftypes.oil
		elseif filetype == "help" then
			icon = buftypes.help
		elseif filetype == "checkhealth" then
			icon = buftypes.checkhealth
		elseif vim.bo.buftype == "terminal" then
			icon = buftypes.terminal
		elseif vim.bo.buftype == "nofile" then
			icon = buftypes.nofile
		end
		return icon[type]
	end
end

FileInfo.path = function()
	local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ":.")
	if filename == "" then
		return "[No Name]"
	end
	return "%<" .. filename
end

FileInfo.component = function(icon_type)
	return {
		{
			FileInfo.icon(icon_type),
			padding = 1,
		},
		{
			FileInfo.path,
			padding = { right = 1 },
		},
		{
			function()
				return "[+]"
			end,
			padding = { right = 1 },
			color = { gui = "bold" },
			cond = function()
				return vim.bo.modified
			end,
		},
		{
			function()
				return ({ full = "󱆠", outline = "󱆡" })[icon_type]
			end,
			padding = { right = 1 },
			cond = function()
				return vim.bo.readonly
			end,
		},
		{
			function()
				return ({ full = "", outline = "" })[icon_type]
			end,
			padding = { right = 1 },
			cond = function()
				return not vim.bo.modifiable
			end,
		},
	}
end

if use_winbar then
	winbar.active = {
		lualine_a = {
			unpack(FileInfo.component("full")),
		},
		lualine_c = {
			{
				function()
					return ""
				end,
				color = "Normal",
				draw_empty = true,
			},
		},
	}
	winbar.inactive = {
		lualine_a = {
			unpack(FileInfo.component("outline")),
		},
		lualine_b = {
			{
				function()
					return ""
				end,
				draw_empty = true,
			},
		},
	}
	-- insert("a", {
	-- 	function()
	-- 		return " "
	-- 	end,
	-- 	padding = {},
	-- })
else
	insert("a", {
		"filename",
		icon = "",
		path = 1,
	})
	statusline.inactive.lualine_c = {
		-- Dummy component that centers the subsequent section.
		{
			function()
				return "%="
			end,
		},
		{
			"filename",
			icons_enabled = true,
			icon = "",
			path = 1,
		},
	}
end

insert("a", {
	"filetype",
	icons_enabled = true,
	colored = false,
	cond = function()
		return use_winbar or winwidth(0) > 73
	end,
})

-- insert("a", {
-- 	function()
-- 		return use_winbar and "%m%r%w" or ""
-- 	end,
-- 	padding = {},
-- })

insert("b", {
	function()
		return "%l:%c/%p%%"
	end,
	-- for literal table indexing: https://stackoverflow.com/questions/19331262
	icon = ({ full = "󰆋", outline = "󰆌" }).full,
	cond = function()
		return use_winbar or winwidth(0) > 80
	end,
})

insert("b", {
	function()
		return vim.diagnostic.status()
	end,
	--- @param out string
	fmt = function(out)
		-- Fix: E542: Unbalanced groups.
		-- The output string now starts with "%#(" and ends with "%#)". lualine
		-- doesn't support this rule as of yet and eats the suffix.
		return out:sub(0, -4):sub(4)
	end
})

insert("y", {
	function()
		return require('lsp-progress').progress()
	end,
	-- function()
	--   local clients = vim.lsp.get_active_clients({ bufnr = 0 })
	--   if #clients == 1 then
	--     return string.sub(clients[1].name, 1, 1)
	--   end
	--   local names = vim.tbl_map(function(client)
	--     return client.name
	--   end, clients)
	--   return table.concat(names, ", ")
	-- end,
	icon = ({ full = "", outline = "" }).outline,
	-- cond = function()
	-- 	return #vim.lsp.get_active_clients { bufnr = 0 } > 0
	-- 		and (use_winbar or winwidth(0) > 63)
	-- end,
})

insert("y", {
	"diff",
	colored = true,
	source = function()
		local gitsigns = vim.b.gitsigns_status_dict
		if gitsigns then
			return {
				added = gitsigns.added,
				modified = gitsigns.changed,
				removed = gitsigns.removed,
			}
		end
	end,
})

insert("y", {
	"b:gitsigns_head",
	icon = "",
})

insert("y", {
	"encoding",
	icons_enabled = false,
	cond = function()
		-- Bring more attention by only displaying when not utf-8
		return vim.opt.encoding:get() ~= "utf-8"
			and (use_winbar or vim.fn.winwidth(0) > 53)
	end,
})

insert("y", {
	"fileformat",
	icons_enabled = false,
	cond = function()
		-- Bring more attention by only displaying when not unix
		return vim.opt.fileformat:get() ~= "unix"
			and (use_winbar or vim.fn.winwidth(0) > 46)
	end,
})

insert("z", {
	function()
		return " "
	end,
	padding = {},
})

return {
	{
		"nvim-lualine/lualine.nvim",
		config = function()
			require("lualine").setup {
				options = {
					-- I assume the theme will configure lualine_c and x sections sensibly.
					theme = "auto",
					component_separators = "",
					section_separators = "",
					globalstatus = use_winbar,
				},
				sections = statusline.active,
				inactive_sections = statusline.inactive,
				tabline_section = {
					lualine_a = {
						"filename",
						path = 2,
					},
				},
				winbar = winbar.active,
				inactive_winbar = winbar.inactive,
			}

			-- NOTE: write statusline with ERROR to file.
			-- local nvim_opts = require("lualine.utils.nvim_opts")
			-- local orig_set = nvim_opts.set
			-- nvim_opts.set = function(name, val, opts)
			-- 	local ok, err = pcall(orig_set, name, val, opts)
			-- 	if not ok then
			-- 		vim.fn.writefile(
			-- 		{ tostring(name) .. " => " .. tostring(val) },
			-- 			"/tmp/lualine_err.txt")
			-- 		error(err)
			-- 	end
			-- end

			vim.api.nvim_create_autocmd("User", {
				group = vim.api.nvim_create_augroup(
					"lualine_lsp_progress",
					{ clear = true }
				),
				pattern = "LspProgressStatusUpdated",
				callback = require("lualine").refresh,
			})
		end,
	},
}
