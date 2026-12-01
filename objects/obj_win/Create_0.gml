// Inherit the parent event
event_inherited();
audio_stop_all()
instance_destroy(obj_turn)
instance_destroy(obj_energyInitialize)

audio_play_sound(snd_tadah, 1, false);
audioStartPlayed = 1;
