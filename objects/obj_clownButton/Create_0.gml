// Inherit the parent event
event_inherited();

audio_play_sound(mus_chooseClowns,1,true)
audio_play_sound(mus_chooseClownToccata,1,true)
audio_play_sound(mus_chooseGenesis,1,true)
audio_play_sound(mus_chooseAbbey,1,true)
audio_play_sound(mus_choosePink,1,true)

audio_sound_gain(mus_chooseClowns, 0)
audio_sound_gain(mus_chooseClownToccata, 0)
audio_sound_gain(mus_chooseGenesis, 0)
audio_sound_gain(mus_chooseAbbey, 0)
audio_sound_gain(mus_choosePink, 0)

global.cam_x = -1;
global.cam_end_x = 1366;
global.cam_y = 0
