hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = 1,
})

local terminal = "foot"
local fileManager = "foot yazi"
local menu = "hyprlauncher"

hl.on("hyprland.start", function()
	hl.exec_cmd("ashell")
	hl.exec_cmd("systemctl --user start hyprpolkitagent")
end)

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

hl.config({
	general = {
		gaps_in = 0,
		gaps_out = 0,

		border_size = 2,

		col = {
			active_border = "rgb(50a14f)",
			inactive_border = "rgb(fafafa)",
		},

		resize_on_border = false,

		allow_tearing = false,

		layout = "master",
	},

	decoration = {
		rounding = 0,
		rounding_power = 2,

		active_opacity = 1.0,
		inactive_opacity = 1.0,

		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = 0xee1a1a1a,
		},

		blur = {
			enabled = true,
			size = 3,
			passes = 1,
			vibrancy = 0.1696,
		},
	},

	animations = {
		enabled = false,
	},
})

hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

hl.curve("easy", { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, spring = "easy", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })

hl.config({
	dwindle = {
		preserve_split = true,
	},
})

hl.config({
	master = {
		new_status = "master",
		mfact = 0.6,
		orientation = "left",
	},
})

hl.config({
	scrolling = {
		fullscreen_on_one_column = true,
	},
})

hl.config({
	misc = {
		force_default_wallpaper = -1,
		disable_hyprland_logo = false,
	},
})

hl.config({
	layers = {
		allow_new_top_layers_over_existing_fullscreen = true,
	},
})

hl.config({
	input = {
		kb_layout = "pl",
		kb_variant = "",
		kb_model = "",
		kb_options = "caps:swapescape",
		kb_rules = "",

		follow_mouse = 1,

		sensitivity = 0,

		touchpad = {
			natural_scroll = false,
		},
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

hl.device({
	name = "epic-mouse-v1",
	sensitivity = -0.5,
})

local mainMod = "SUPER"

local function toggleLaptopMonitor()
	local laptop = hl.get_monitor("eDP-1")
	hl.monitor({
		output = "eDP-1",
		mode = "preferred",
		position = "auto",
		scale = 1,
		disabled = laptop ~= nil,
	})
end

hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + SHIFT + RETURN", hl.dsp.exec_cmd(terminal .. " pi"))
local closeWindowBind = hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(
	mainMod .. " + SHIFT + Q",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(terminal .. " nvim ."))
hl.bind(mainMod .. " + SHIFT + V", hl.dsp.exec_cmd(terminal .. " -D ~/.config/nvim pi"))
hl.bind(mainMod .. " + CTRL + SHIFT + V", hl.dsp.exec_cmd(terminal .. " nvim ~/.config/nvim"))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("hyprctl reload"))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd(terminal .. " pi"))
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd(terminal .. " -D ~/.pi/agent pi"))
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.exec_cmd(terminal .. " -D ~/.config/hypr pi"))
hl.bind(mainMod .. " + CTRL + SHIFT + H", hl.dsp.exec_cmd(terminal .. " nvim ~/.config/hypr/hyprland.lua"))
hl.bind(mainMod .. " + SHIFT + G", hl.dsp.exec_cmd(terminal .. " -D ~/game pi"))
hl.bind(mainMod .. " + CTRL + SHIFT + G", hl.dsp.exec_cmd(terminal .. " -D ~/game nvim ."))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.exec_cmd(terminal .. " -D ~/.config/foot pi"))
hl.bind(mainMod .. " + SHIFT + Z", hl.dsp.exec_cmd(terminal .. " -D ~/.config/zsh pi"))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.exec_cmd(terminal .. " -D ~/job-offer-searcher pi"))
hl.bind(mainMod .. " + CTRL + SHIFT + J", hl.dsp.exec_cmd(terminal .. " -D ~/job-offer-searcher nvim ."))
hl.bind(mainMod .. " + SHIFT + A", hl.dsp.exec_cmd(terminal .. " -D ~/game/api pi"))
hl.bind(mainMod .. " + CTRL + SHIFT + A", hl.dsp.exec_cmd(terminal .. " -D ~/game/api nvim ."))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd(terminal .. " -D ~/game/web pi"))
hl.bind(mainMod .. " + CTRL + SHIFT + W", hl.dsp.exec_cmd(terminal .. " -D ~/game/web nvim ."))
hl.bind(mainMod .. " + J", hl.dsp.layout("cyclenext"))
hl.bind(mainMod .. " + K", hl.dsp.layout("cycleprev"))
hl.bind(mainMod .. " + H", hl.dsp.layout("mfact -0.05"), { repeating = true })
hl.bind(mainMod .. " + L", hl.dsp.layout("mfact +0.05"), { repeating = true })
hl.bind(mainMod .. " + SPACE", hl.dsp.layout("swapwithmaster ignoremaster"))
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd("firefox"))
hl.bind(mainMod .. " + F1", toggleLaptopMonitor)
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("thunderbird"))
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("signal-desktop"))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("vesktop"))

hl.bind("Print", hl.dsp.exec_cmd('hyprscreenshot -m "$(hyprctl activeworkspace -j | jq -r .monitor)" --action copy'))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("hyprscreenshot --action copy"))

hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

for i = 1, 10 do
	local key = i % 10
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.config({ binds = { allow_workspace_cycles = true } })
hl.bind(mainMod .. " + TAB", hl.dsp.focus({ workspace = "previous" }))

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })
hl.bind("SHIFT + XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 100%"), { locked = true })
hl.bind("SHIFT + XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 0"), { locked = true })
hl.bind("SHIFT + XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 1"), { locked = true })
hl.bind("SHIFT + XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 0"), { locked = true })

local suppressMaximizeRule = hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})

hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})

package.path = package.path .. ";" .. os.getenv("HOME") .. "/.config/hypremoji/?.lua"
require("hypremoji")
