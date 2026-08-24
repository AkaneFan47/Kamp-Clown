var energyWODec = string_format(global.energy, 2, 0)
draw_set_font(mcFont_bigger)
draw_self()
draw_set_colour(c_green)
draw_text(x+25, y, energyWODec)
draw_set_colour(c_white)
draw_healthbar(x, y+32, x+100, y+64, global.energy, c_black, c_red, c_green, 0, true, true);