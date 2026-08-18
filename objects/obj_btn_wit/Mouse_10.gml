// Inherit the parent event
event_inherited();


//PlaySoundWhenHovered

global.witFail = true;
if(global.energy <= 49){
	global.failRate = global.energy / 49

	var temprate = (1 - global.failRate)
	
	global.failRate = temprate * 100
} else{
global.failRate = 0;
}
