// Inherit the parent event
event_inherited();

var showNum = string_format(global.failRate, 2, 0)

if (global.stamFail){
	draw_text(x, y-25, $"Fail Rate: {showNum}%")
}
