-- Stolen from cynthia
local FONT = {
	size = 10,
	line_height = 1.0,
	square_overflow = "Always",
	load_target = "Normal",
	render_target = "Normal",
	fallback_fonts = {
		"Noto Sans Mono",
		{
			family = "Iosevka Fixed",
			weight = "Regular",
			harfbuzz_features = {
				--"cv32=19", "cv34=1",
				--"cv44=4", "cv45=2", "cv54=7",
				"cv73=3",
				"VSAO=3", "VSAM=1", "VSAK=1", "VSAL=2", "VSAN=1", "VSAH=1", "VSAD=0",
				"VSAB=9", "VSAA=1", "VDAC=2",
			}
		},
		{ family = "Noto Emoji", assume_emoji_presentation = true },
		"Symbols Nerd Font Mono",
	},
	rules = {
		{
			intensity = "Normal",
			font = {
				family = "Comic Code",
				freetype_load_flags = "FORCE_AUTOHINT",
			},
		},
		{
			intensity = "Normal",
			italic = true,
			font = {
				family = "Comic Code",
				freetype_load_flags = "FORCE_AUTOHINT",
				style = "Italic",
			},
		},
		{
			intensity = "Bold",
			font = {
				family = "Comic Code",
				freetype_load_flags = "NO_HINTING",
				weight = "Bold",
			},
		},
		{
			intensity = "Bold",
			italic = true,
			font = {
				family = "Comic Code",
				freetype_load_flags = "NO_HINTING",
				weight = "Bold",
				style = "Italic",
			},
		},
	},
}

local config = {
	font_size = FONT.size,
	line_height = FONT.line_height,
	freetype_load_target = FONT.load_target,
	freetype_render_target = FONT.render_target,
	allow_square_glyphs_to_overflow_width = FONT.square_overflow,

	use_cap_height_to_scale_fallback_fonts = true,
	bold_brightens_ansi_colors = true,
	color_scheme = "mellow-edit",
	hide_tab_bar_if_only_one_tab = true,
	enable_scroll_bar = false,
	window_padding = {
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
	},
	tab_max_width = 32,
	use_fancy_tab_bar = false,
	tab_bar_at_bottom = false,
	launch_menu = {},

	window_background_opacity = 0.8,

	colors = {
		tab_bar = {
			background = "rgba(20, 18, 18, 0.8)",
			active_tab = {
				bg_color = "rgba(20, 18, 18, 0.8)",
				fg_color = "#c9c7cd",
			},
			inactive_tab = {
				bg_color = "rgba(20, 18, 18, 0.8)",
				fg_color = "#5f5757",
			},
			inactive_tab_hover = {
				bg_color = "rgba(20, 18, 18, 0.9)",
				fg_color = "#c9c7cd",
			},
			new_tab = {
				bg_color = "rgba(20, 18, 18, 0.8)",
				fg_color = "#5f5757",
			},
			new_tab_hover = {
				bg_color = "rgba(20, 18, 18, 0.9)",
				fg_color = "#c9c7cd",
			},
		},
	},

	keys = {
		{ key = "f",         mods = "CTRL|SHIFT", action = wezterm.action.SendString("\x1b[70;5u") },
		{ key = "Space",     mods = "CTRL",       action = wezterm.action.SendString("\x1b[27;5;32~") },
		{ key = "1",         mods = "CTRL",       action = wezterm.action.SendString("\x1b[49;5u") },
		{ key = "2",         mods = "CTRL",       action = wezterm.action.SendString("\x1b[50;5u") },
		{ key = "3",         mods = "CTRL",       action = wezterm.action.SendString("\x1b[51;5u") },
		{ key = "4",         mods = "CTRL",       action = wezterm.action.SendString("\x1b[52;5u") },
		{ key = "5",         mods = "CTRL",       action = wezterm.action.SendString("\x1b[53;5u") },
		{ key = "Backspace", mods = "CTRL",       action = wezterm.action.SendString("\x17") },

		-- launcher
		{ key = "Space",     mods = "CTRL|SHIFT", action = "ShowLauncher" },

		-- , and . navigation between tabs
		{ key = "<",         mods = "CTRL|SHIFT", action = wezterm.action.ActivateTabRelative(-1) },
		{ key = ">",         mods = "CTRL|SHIFT", action = wezterm.action.ActivateTabRelative(1) },
	},

	mouse_bindings = {
		-- Change the default selection behavior so that it only selects text,
		-- but doesn't copy it to a clipboard or open hyperlinks.
		{
			event = { Up = { streak = 1, button = "Left" } },
			mods = "NONE",
			action = wezterm.action { ExtendSelectionToMouseCursor = "Cell" }
		},

		-- Don't automatically copy the selection to the clipboard
		-- when double clicking a word
		{
			event = { Up = { streak = 2, button = "Left" } },
			mods = "NONE",
			action = "Nop",
		},

		-- Ctrl-click will open the link under the mouse cursor
		{
			event = { Up = { streak = 1, button = "Left" } },
			mods = "CTRL",
			action = "OpenLinkAtMouseCursor",
		},
	},
	color_scheme_dirs = {
		wezterm.home_dir .. "/.config/wezterm/colors"
	},
}

if FONT.fonts then
	config.font = wezterm.font_with_fallback(FONT.fonts)
end

local function tab_title(tab)
	local title = tab.tab_title
	if title and #title > 0 then
		return title
	end
	return tab.active_pane.title
end

wezterm.on("format-tab-title", function(tab, tabs, panes, config, hover, max_width)
	local pane = tab.active_pane

	local title = tab_title(tab)
	title = wezterm.truncate_right(title, max_width - 2)

	title = " " .. title .. " "

	local active = tab.is_active
	local unread = pane.has_unseen_output

	local parts = {}

	if active then
		parts[#parts + 1] = { Attribute = { Underline = "Single" } }
		parts[#parts + 1] = { Text = "\x1b[58:2::106:140:188m" }
	elseif unread then
		parts[#parts + 1] = { Attribute = { Underline = "Single" } }
		parts[#parts + 1] = { Text = "\x1b[58:2::245:160:145m" }
	end

	if pane.domain_name ~= "local" then
		if active then
			parts[#parts + 1] = { Foreground = { AnsiColor = "Blue" } }
		end
		parts[#parts + 1] = { Text = " [" .. pane.domain_name .. "]" }
	end

	if active or unread then
		parts[#parts + 1] = { Foreground = { Color = "#c9c7cd" } }
	elseif hover then
		parts[#parts + 1] = { Foreground = { Color = "#c9c7cd" } }
	else
		parts[#parts + 1] = { Foreground = { Color = "#5f5757" } }
	end

	parts[#parts + 1] = { Text = title }

	return parts
end)

return config
