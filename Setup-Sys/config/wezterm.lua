local wezterm = require("wezterm")

return {
	font = wezterm.font("MesloLGS NF"),
	default_prog = { "zsh" },
	window_background_opacity = 0.8,
	window_decorations = "RESIZE",

	-- 直接套用內建的配色主題
	-- 你可以換成 'Tango Dark', 'Ubuntu', 或是 'Gnome'
	color_scheme = "Kanagawa Dragon (Gogh)",
	colors = {
		-- 將背景色強制設定為「深藍色」
		background = "#1a1b26", -- 這是一款接近深夜藍的 Hex 色碼

		-- (選用) 如果你覺得 Kanagawa 原本的游標顏色在深藍色下不明顯，可以一併修改
		-- cursor_bg = '#c8c093', -- Kanagawa 的米黃色作為游標
	},
}
