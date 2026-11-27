local c = require("enes.theme.palette")

local function mode(color)
  return {
    a = { fg = c.bg_dark, bg = color, gui = "bold" },
    b = { fg = color, bg = c.bg_hl },
    c = { fg = c.fg_dark, bg = c.bg_float },
  }
end

return {
  normal   = mode(c.blue),
  insert   = mode(c.green),
  visual   = mode(c.purple),
  replace  = mode(c.red),
  command  = mode(c.orange),
  terminal = mode(c.teal),
  inactive = {
    a = { fg = c.comment, bg = c.bg_dark },
    b = { fg = c.comment, bg = c.bg_dark },
    c = { fg = c.comment, bg = c.bg_dark },
  },
}
