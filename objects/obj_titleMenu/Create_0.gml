width = 64;
height = 104;

op_border = 8;
op_space = 42;

mute = false;

pos = 0;

option[0,0] = "Start"
option[0,1] = "Settings"
option[0,2] = "Exit" 

option[1,0] = "Fullscreen"
option[1,1] = "Mute Audio"
option[1,2] = "Controls"
option[1,3] = "Back"

option[2,0] = " "

op_length = 0;
menu_level = 0;

controls = false;

clown = 0;

audio_play_sound(mus_question1,1,true)
	audio_play_sound(mus_question2,2,true,1)
	audio_play_sound(mus_question3,3,true,1)
	audio_play_sound(mus_question4,4,true,1)
	audio_play_sound(mus_question5,5,true,1)
	