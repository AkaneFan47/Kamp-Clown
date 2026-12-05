// Inherit the parent event
event_inherited();
if !audio_is_playing(mus_undisturbed){

audio_play_sound(mus_undisturbed,2,true)
} else{
audio_pause_all()
audio_resume_sound(mus_undisturbed);
audio_sound_gain(mus_undisturbed, 1,300)
}

// moveClown = 16;
image_yscale = 1
image_xscale = 1