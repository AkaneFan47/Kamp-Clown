function scr_set_defaults_for_text(){
	lineBreak_pos[0,page_number] = 999;
	lineBreak_num[page_number] = 0;
	lineBreak_offset[page_number] = 0; 
	
	txtb_spr[page_number] = spr_textboxTest;
	speaker_Sprite[page_number] = noone;

	spr_id[page_number] = 0;	
	
	// 1 - center, 2 - left, 3 - right, 4- 1/3, 5- 2/3	
	speakerSide[page_number] = 1;
	
	
	snd[page_number] = snd_vc1;
}

/// @param string
/// @param [character]
/// @param [sprite_index] the frame in which the sprite is located
/// @param [speaker side]
function scr_text(_text){
	
scr_set_defaults_for_text();
text[page_number] = _text;

//get character info
if argument_count >1 {
	
	switch(argument[1]){
		
		case "toccata":
		speaker_Sprite[page_number] = spr_toccata_sprites
		
		snd[page_number] = snd_tct1
	
		break;
	
	
	}
	
	if(argument[2]){
		spr_id[page_number] = argument[2]
	}
	
	if(argument[3]){
	speakerSide[page_number] = argument[3]
	}
	

}


page_number++;

}







/// @param option
/// @param link ID
function scr_options(_option, _link_id){
option[option_number] = _option;
option_link_id[option_number] = _link_id;

option_number++;
}


/// @param text_id
function create_textbox(_text_id){

 with (instance_create_depth(0,0,-9999,obj_textbox))	{
	scr_gameText(_text_id);
 }
}




