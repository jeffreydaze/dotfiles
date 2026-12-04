local wezterm = require 'wezterm'
local act = wezterm.action
local M = {}

M.keys = {
	-- Rename Tab
	{
		key = ',',
		mods = 'LEADER',
		action = act.PromptInputLine {
			description = 'Name for Tab.',
			action = wezterm.action_callback(
				function(window, pane, line)
					if line then
						window:active_tab():set_title(line)
					end
				end
			),
		},
	},
	-- Vertical Split
	{
		key = '|',
		mods = 'LEADER|SHIFT',
		action = act.SplitPane {
			direction = 'Right',
			size = { Percent = 50 },
		},
	},
	-- Horizontal Split
	{
		key = '-',
		mods = 'LEADER',
		action = act.SplitPane {
			direction = 'Down',
			size = { Percent = 50 },
		},
	},
	-- Navigate Splits
	{
		key = 'LeftArrow',
		mods = 'CTRL|SHIFT',
		action = act.ActivatePaneDirection 'Left',
	},
	{
		key = 'RightArrow',
		mods = 'CTRL|SHIFT',
		action = act.ActivatePaneDirection 'Right',
	},
}

M.mouse_bindings = {
	-- Right click pastes the Windows clipboard at the cursor
	{
		event = { Down = { streak = 1, button = 'Right' } },
		mods = 'NONE',
		action = act.PasteFrom 'Clipboard',
	},
}

function M.setup(config)
	config.keys = M.keys
	config.mouse_bindings = M.mouse_bindings
end

return M
