// Inherit the parent event
event_inherited();

//PlaySoundWhenHovered
audio_stop_sound(snd_bell_C);
audio_play_sound(snd_bell_C,1,false)
audio_sound_pitch(snd_bell_C,2.51984171274)

global.witFail = true;
if(global.energy <= 42){
	global.failRate = global.energy / 42

	var temprate = (1 - global.failRate)
	
	global.failRate = temprate * 100
} else{
global.failRate = 0;
}
