local c = require("enes.theme.amethyst.palette")

local function mode(accent, surface)
	return {
		a = {
			fg = c.bg_dark,
			bg = accent,
			gui = "bold",
		},
		b = {
			fg = c.fg,
			bg = surface,
		},
		c = {
			fg = c.fg_mid,
			bg = c.bg_bar,
		},
	}
end

return {
	normal = mode(c.purple, c.line_normal),
	insert = mode(c.green, c.line_insert),
	visual = mode(c.magenta, c.line_visual),
	replace = mode(c.red, c.line_replace),
	command = mode(c.yellow, c.line_command),
	terminal = mode(c.teal, c.line_terminal),

	inactive = {
		a = {
			fg = c.comment,
			bg = c.bg_dark,
		},
		b = {
			fg = c.comment,
			bg = c.bg_dark,
		},
		c = {
			fg = c.fg_gutter,
			bg = c.bg_dark,
		},
	},
}
