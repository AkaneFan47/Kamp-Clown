depth = -999;

textbox_width = 640;
textbox_height = 160;
border = 20;
line_sep = 24;
line_width = textbox_width - border *2;

txtb_spr[0] = spr_textboxTest;

txtb_img = 0;
txtb_img_speed= 1;

text_x_offset[0] = 483;
//the text
page = 0;
page_number = 0;
text[0] = "";
text_length[0] = string_length(text[0]);

char[0,0] = "";
charX[0,0] = "";
charY[0,0] = "";

draw_char = 0;
text_speed = 1

//options
option[0] = "";
option_link_id[0] = -1;
option_pos = 0;
option_number = 0;

text_x_offset[0] = 483

setup = false;

//sound
snd_delay = 4;
snd_count = snd_delay;
randomPitch = 1
	

//effects
scr_set_defaults_for_text()
last_free_space = 0;
text_pauseTimer = 0;
text_pause_time = 16;

