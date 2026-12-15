hl.config({
	general = {
		gaps_in = 1,
		gaps_out = 1,
		gaps_workspaces = 1,

		border_size = 1,

		col = {
			active_border = "rgba(767676ff)", --active_border = { colors = { "rgba(5BCEFAFF)", "rgba(F5A9B8FF)", "rgba(FFFFFFFF)" }, angle = 45 },
			inactive_border = "rgba(828282ff)",
		},
		resize_on_border = false, --drag window with this

		snap = {
			enabled = true,
			respect_gaps = true,
		},
	},
	decoration = {
		rounding_power = 2,
		rounding = 15,

		shadow = {
			enabled = false,
		},

		blur = {
			enabled = false,
			xray = false,
			special = false, --wat's dis? it's bluring behind a special workspace.
			new_optimizations = true, --needed for xray
			size = 3,
			passes = 1,
		},
		dim_inactive = true,
		dim_strength = 0.03,
		dim_special = 0.1,
	},
	animations = {
		enabled = true,
	},
	dwindle = {
		preserve_split = true,
	},
})
