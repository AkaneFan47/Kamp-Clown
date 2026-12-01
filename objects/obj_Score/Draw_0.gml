draw_set_font(mcFont_bigger)
draw_text(x+100, y-200, $"Strength: {global.str}")
draw_text(x+100, y-150, $"Stamina: {global.stm}")
draw_text(x+100, y-100,$"Agility: {global.agi}")
draw_text(x+100, y-50, $"Wit: {global.wit}")

totalScore = 0;

totalScore = (global.str + global.stm + global.agi + global.wit + global.money + global.energy) * global.turn

draw_text(x+100, y, $"Score: {totalScore}")
