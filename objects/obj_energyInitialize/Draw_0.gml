

var energyWODec = string_format(global.energy, 2, 0)

draw_set_font(mcFont_bigger)
draw_self()

//draw_text_ext_transformed_colour(x+22, y-2, energyWODec,24,100,1.23,1.23,0,c_black,c_black,c_black,c_black,1)
draw_set_colour(c_green)
draw_text_colour(x+25, y, energyWODec,c_white,c_white,c_white,c_white,1)

draw_set_colour(c_white)

draw_healthbar(x-50, y+32, x+150, y+64, global.energy, c_black, c_red, c_green, 0, true, true);