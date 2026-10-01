// Inherit the parent event
event_inherited();

//PlaySoundWhenHovered
audio_stop_sound(global.hover);
audio_play_sound(global.hover,1,false)
audio_sound_pitch(global.hover,global.hover4)

global.witFail = true;
if(global.energy <= 42){
	global.failRate = global.energy / 42

	var temprate = (1 - global.failRate)
	
	global.failRate = temprate * 100
} else{
global.failRate = 0;
}
