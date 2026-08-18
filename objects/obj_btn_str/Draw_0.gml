// Inherit the parent event
event_inherited();


var showNum = string_format(global.failRate, 2, 0)

if (global.strFail){
	draw_text(x, y-50, $"Fail Rate: {showNum}%")
}
