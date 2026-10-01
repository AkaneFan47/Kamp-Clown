// Inherit the parent event
event_inherited();

audio_stop_sound(global.hover);
audio_play_sound(global.hover,1,false)
audio_sound_pitch(global.hover,global.hover2)

global.stamFail = true;
if(global.energy <= 49){
	global.failRate = global.energy / 49

	var temprate = (1 - global.failRate)
	
	global.failRate = temprate * 100
} else{
global.failRate = 0;
}

