draw_self()
draw_set_colour(c_green)
draw_text(x+25, y, global.energy)
draw_set_colour(c_white)
draw_healthbar(x, y+32, x+100, y+64, global.energy, c_black, c_red, c_green, 0, true, true);