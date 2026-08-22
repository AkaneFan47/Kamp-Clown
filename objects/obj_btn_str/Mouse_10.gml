// Inherit the parent event
event_inherited();

//PlaySoundWhenHovered

audio_stop_sound(snd_bell_C);
audio_play_sound(snd_bell_C,1,false)
audio_sound_pitch(snd_bell_C,1.33483955699)

global.strFail = true;
if(global.energy <= 54){
	global.failRate = global.energy / 54

	var temprate = (1 - global.failRate)
	
	global.failRate = temprate * 100
} else{
global.failRate = 0;
}
