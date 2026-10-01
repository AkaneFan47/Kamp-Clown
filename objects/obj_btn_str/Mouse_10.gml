// Inherit the parent event
event_inherited();

//PlaySoundWhenHovered

audio_stop_sound(global.hover);
audio_play_sound(global.hover,1,false)
audio_sound_pitch(global.hover,global.hover1)

global.strFail = true;
if(global.energy <= 54){
	global.failRate = global.energy / 54

	var temprate = (1 - global.failRate)
	
	global.failRate = temprate * 100
} else{
global.failRate = 0;
}
