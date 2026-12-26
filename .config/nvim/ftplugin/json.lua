vim.api.nvim_buf_create_user_command(
	0,
	"JsonSort",
	function(opts)
		if opts.bang then
			vim.cmd [[%!jq -S 'walk(if type == "array" then sort else . end)']]
		else
			vim.cmd [[%!jq -S '.']]
		end
	end,
	{
		desc = "Sort keys in json. Use bang to sort arrays as well.",
		nargs = 0,
		bang = true
	}
)
