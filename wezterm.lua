local wezterm = require("wezterm")
local config = wezterm.config_builder()
local colors = require("colors")

config.automatically_reload_config = true
config.font_size = 13.0
config.font = wezterm.font_with_fallback({
	{ family = "JetBrains Mono", weight = "Bold" },
	{ family = "Hiragino Sans", weight = "Medium" },
	"Apple Color Emoji",
})
config.use_ime = true
config.treat_east_asian_ambiguous_width_as_wide = false

-- Claude Code互換性のための設定
config.enable_kitty_keyboard = false
config.enable_csi_u_key_encoding = false
config.window_background_opacity = 0.6
config.macos_window_background_blur = 15

----------------------------------------------------
-- Tab
----------------------------------------------------
-- タイトルバーを非表示
config.window_decorations = "RESIZE"
-- タブバーの表示
config.show_tabs_in_tab_bar = true
-- タブが一つの時は非表示
config.hide_tab_bar_if_only_one_tab = true
-- falseにするとタブバーの透過が効かなくなる
-- config.use_fancy_tab_bar = false

-- タブバーの透過
config.window_frame = {
	inactive_titlebar_bg = "none",
	active_titlebar_bg = "none",
}

-- タブバーを背景色に合わせる
config.window_background_gradient = {
	colors = { "#000000" },
}

-- タブの追加ボタンを非表示
config.show_new_tab_button_in_tab_bar = false
-- nightlyのみ使用可能
-- タブの閉じるボタンを非表示
config.show_close_tab_button_in_tabs = false

-- colors.luaの色設定を適用し、タブ設定を追加
colors.colors.tab_bar = {
	inactive_tab_edge = "none",
}
config.colors = colors.colors

-- タブの形をカスタマイズ
-- タブの左側の装飾
local SOLID_LEFT_ARROW = wezterm.nerdfonts.ple_lower_right_triangle
-- タブの右側の装飾
local SOLID_RIGHT_ARROW = wezterm.nerdfonts.ple_upper_left_triangle

wezterm.on("format-tab-title", function(tab, tabs, panes, config, hover, max_width)
	local background = "#5c6d74"
	local foreground = "#FFFFFF"
	local edge_background = "none"
	if tab.is_active then
		background = "#25b7c0"
		foreground = "#FFFFFF"
	end
	local edge_foreground = background
	local tab_title = tab.tab_title
	if #tab_title == 0 then
		tab_title = tab.active_pane.title
	end
	local title = "   " .. wezterm.truncate_right(tab_title, max_width - 1) .. "   "
	return {
		{ Background = { Color = edge_background } },
		{ Foreground = { Color = edge_foreground } },
		{ Text = SOLID_LEFT_ARROW },
		{ Background = { Color = background } },
		{ Foreground = { Color = foreground } },
		{ Text = title },
		{ Background = { Color = edge_background } },
		{ Foreground = { Color = edge_foreground } },
		{ Text = SOLID_RIGHT_ARROW },
	}
end)

-- カーソルの設定はcolors.luaで管理

----------------------------------------------------
-- keybinds
----------------------------------------------------
config.disable_default_key_bindings = true
config.keys = require("keybinds").keys
config.key_tables = require("keybinds").key_tables
config.leader = { key = "q", mods = "CTRL", timeout_milliseconds = 2000 }

return config
