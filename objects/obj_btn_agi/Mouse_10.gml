// Inherit the parent event
event_inherited();

audio_stop_sound(snd_bell_C);
audio_play_sound(snd_bell_C,1,false)
audio_sound_pitch(snd_bell_C,1.99999961777)

global.agiFail = true;
if(global.energy <= 53){
	global.failRate = global.energy / 53

	var temprate = (1 - global.failRate)
	
	global.failRate = temprate * 100
} else{
global.failRate = 0;
}

