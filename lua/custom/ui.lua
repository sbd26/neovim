-- same table structure as bd26/config.lua (formerly nvconfig.lua). Everything is optional.
local M = {}

M.base2 = {
	theme = "onedark",
	hl_override = { Comment = { italic = true }, ["@comment"] = { italic = true } },
}

M.ui = { statusline = { theme = "default" }, cmp = { style = "default" } }
M.dashboard = {
	load_on_startup = true,
	header = {
		[[          ▀████▀▄▄              ▄█ ]],
		[[            █▀    ▀▀▄▄▄▄▄    ▄▄▀▀█ ]],
		[[    ▄        █          ▀▀▀▀▄  ▄▀  ]],
		[[   ▄▀ ▀▄      ▀▄              ▀▄▀  ]],
		[[  ▄▀    █     █▀   ▄█▀▄      ▄█    ]],
		[[  ▀▄     ▀▄  █     ▀██▀     ██▄█   ]],
		[[   ▀▄    ▄▀ █   ▄██▄   ▄  ▄  ▀▀ █  ]],
		[[    █  ▄▀  █    ▀██▀    ▀▀ ▀▀  ▄▀  ]],
		[[   █   █  █      ▄▄           ▄▀   ]],
	},
}

return M
