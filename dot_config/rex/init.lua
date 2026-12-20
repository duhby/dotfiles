rex.action({
	name = "open_history_nvim",
	title = "Open Scrollback in Neovim",
	run = function(ctx)
		local block_id = ctx.block_id
		-- Capture the pane's screen and scrollback to a temp file and open in nvim
		local cmd = string.format(
			"tmp=$(mktemp /tmp/rex-history.XXXXXX) && rex capture -b %q --trim > \"$tmp\" && nvim '+?\\S' -c 'noh' -c 'set clipboard=unnamedplus' \"$tmp\" && rm -f \"$tmp\"",
			block_id
		)
		-- Opens in a new window (tab), or use pane.split for a split pane
		rex.session.new_window({
			layout = rex.layout.block({
				flavor = "com.superlogical.terminal.shell",
				options = {
					command = { "sh", "-c", cmd },
				},
			}),
		})
	end,
})

rex.bind("ctrl+shift+e", "open_history_nvim")
