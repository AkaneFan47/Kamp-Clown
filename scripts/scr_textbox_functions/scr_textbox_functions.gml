function scr_set_defaults_for_text(){
	lineBreak_pos[0,page_number] = 999;
	lineBreak_num[page_number] = 0;
	lineBreak_offset[page_number] = 0; 
	
	//varible for every letter
	for (var c=0; c< 500; c++){
	col_1[c,page_number] = c_white
	col_2[c,page_number] = c_white
	col_3[c,page_number] = c_white
	col_4[c,page_number] = c_white
	
	floatText[c,page_number] = 0;
	floatDir[c,page_number] = c*20;
	
	shakeText[c,page_number] = 0;
	shakeDir[c,page_number] = irandom(360);
	shakeTimer[c,page_number] = irandom(4);
	}
	
	txtb_spr[page_number] = spr_textbox1;
	speaker_Sprite[page_number] = noone;

	spr_id[page_number] = 0;	
	
	// 1 - center, 2 - left, 3 - right, 4- 1/3, 5- 2/3	
	speakerSide[page_number] = 1;
	
	
	snd[page_number] = snd_vc1;
	
	//Which draw of the 5 to draw the sprite in
	spriteDrawNum[page_number] = 0;
	charSprite[page_number] = noone;
	charSprIndex[page_number] = 0;
	charSprLocation[page_number] = 0;
}



//text vfx

///@param 1st_char
///@param last_char
///@param color1
///@param col2
///@param col3
///@param col4
function scr_textColor(_start, _end, _col1,_col2,_col3,_col4){
	
	for (var c = _start; c <= _end; c++){
	col_1[c,page_number-1]= _col1
	col_2[c,page_number-1]= _col2
	col_3[c,page_number-1]= _col3
	col_4[c,page_number-1]= _col4
	}

}

///@param 1st_char
///@param last_char
function scr_textFloat(_start, _end){
	for (var c = _start; c <= _end; c++){
	floatText[c,page_number-1] = true;

	}  

}
	


///@param 1st_char
///@param last_char
function scr_textShake(_start, _end){
	for (var c = _start; c <= _end; c++){
	shakeText[c,page_number-1] = true;

	}  

}


/// @param string
/// @param [character]
/// @param [sprite_index] the frame in which the sprite is located, 999 shows no sprite
/// @param [speaker_side] where the sprite is located
/// @param [char2] 2nd character shown
/// @param [spr_index2] frame of sprite, 999 shows no sprite
/// @param [2ndcharacter_side] where the 2nd character is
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
		
		case "jello":
		speaker_Sprite[page_number] = spr_jelloSprites
		
		snd[page_number] = snd_jloTalk
	
		break;
		
		
		case "ring":
		//speaker_Sprite[page_number] = spr_toccata_sprites
		
		snd[page_number] = snd_rngTalk
	
		break;
		
		case "abbey":
		speaker_Sprite[page_number] = spr_abbey_Sprites
		
		snd[page_number] = snd_abyTalk
	
		break;
	
		case "pink":
		speaker_Sprite[page_number] = spr_pink_sprites
		
		snd[page_number] = snd_pnkTalk
	
		break;
		
		case "copper":
		//speaker_Sprite[page_number] = spr_toccata_sprites
		
		snd[page_number] = snd_cprTalk
	
		break;
		
		case "genesis":
		speaker_Sprite[page_number] = spr_genesisSprites
		
		snd[page_number] = snd_gnsTalk
	
		break;
		
		case "plum":
		//speaker_Sprite[page_number] = spr_toccata_sprites
		
		snd[page_number] = snd_plmTalk
	
		break;
		
		case "emma":
		speaker_Sprite[page_number] = spr_emma_sprites
		
		snd[page_number] = snd_emaTalk
	
		break;
		
		case "radio":
		speaker_Sprite[page_number] = spr_radio_sprites
		
		snd[page_number] = snd_rdhTalk
	
		break;
		
		case "sarmy":
		speaker_Sprite[page_number] = spr_sarmySprites
		
		snd[page_number] = snd_srmyTalk
	
		break;
		case "sarmy2":
		speaker_Sprite[page_number] = spr_sarmy2Sprites
		
		snd[page_number] = snd_srmyTalk
	
		break;
		
		
		
//--------------------------- Ringmaster talking with char sprites --------------------//
		case "ringT":
		speaker_Sprite[page_number] = spr_toccata_sprites
		
		snd[page_number] = snd_rngTalk
		break;
		
		case "ringJ":
		speaker_Sprite[page_number] = spr_jelloSprites
		
		snd[page_number] = snd_rngTalk
		break;
		case "ringA":
		speaker_Sprite[page_number] = spr_abbey_Sprites
		
		snd[page_number] = snd_rngTalk
		break;
		
		case "ringR":
		speaker_Sprite[page_number] = spr_radio_sprites
		
		snd[page_number] = snd_rngTalk
		break;
		case "ringE":
		speaker_Sprite[page_number] = spr_emma_sprites
		
		snd[page_number] = snd_rngTalk
		break;
		
		case "ringP":
		speaker_Sprite[page_number] = spr_pink_sprites
		
		snd[page_number] = snd_rngTalk
		case "ringG":
		speaker_Sprite[page_number] = spr_genesisSprites
		
		snd[page_number] = snd_rngTalk
	
	}
	
	if(argument[2]){
		show_debug_message($"Current Sprite:{speaker_Sprite[page_number]}")
		if (argument[2] == 999){
		speaker_Sprite[page_number] = spr_empty
		} else{
		spr_id[page_number] = argument[2]
		}
		show_debug_message($"Current Sprite:{speaker_Sprite[page_number]}")
	}
	
	if(argument[3]){
	speakerSide[page_number] = argument[3]
	}
	

}

if argument_count >3{

	switch(argument[4]){
		
			case "toccata":
			charSprite[page_number] = spr_toccata_sprites
			break;
		
			case "jello":
			charSprite[page_number] = spr_jelloSprites
			break;
			
			case "abbey":
			charSprite[page_number] = spr_abbey_Sprites
		
	
			break;
	
			case "pink":
			charSprite[page_number] = spr_pink_sprites
	
			break;
		
			case "copper":
			//charSprite[page_number] = spr_toccata_sprites
	
			break;
		
			case "genesis":
			charSprite[page_number] = spr_genesisSprites
		
			break;
		
			case "plum":
			//charSprite[page_number] = spr_toccata_sprites
		
			break;
		
			case "emma":
			charSprite[page_number] = spr_emma_sprites
		
			break;
		
			case "radio":
			charSprite[page_number] = spr_radio_sprites
		
			break;
			case "sarmy":
			charSprite[page_number] = spr_sarmySprites
	
			break;
			case "sarmy2":
			charSprite[page_number] = spr_sarmy2Sprites
	
			break;
		
		
	}
	
	if(argument[5]){
		charSprIndex[page_number] = argument[5]
	}
	
	if(argument[6]){
		charSprLocation[page_number] = 683
	

		//left portrait
		if (argument[6] == 2){
			charSprLocation[page_number] = 341.5
		} 
		
		//right portrait
		if (argument[6] == 3){
			charSprLocation[page_number] = 1024.5
		}
		
		//1/3 portrait
		if (argument[6] == 4){
			charSprLocation[page_number] = 512.25
		}
		
		//2/3 portrait
		if (argument[6] == 5){
			charSprLocation[page_number] = 853.75
		}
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





	/*
/// @param ShowSprite_number Which draw_ext to draw (2-5)
/// @param Sprite
/// @param [Sprite_Index]
/// @param [Speaker_Side]
function scr_showSprite(_spriteNumber2, _sprite2, _spriteIndex2, _speakderSide2){
 

scr_set_defaults_for_text();

spriteDrawNum[page_number] = argument[0]

switch(argument[1]){
		
		case "toccata":
		charSprite[page_number] = spr_toccata_sprites;
		break;
	

		case "jello":
		speaker_Sprite[page_number] = spr_jelloSprites
		
		break;
		
		
		case "ring":
		//speaker_Sprite[page_number] = spr_toccata_sprites
		
		break;
		
		case "abbey":
		speaker_Sprite[page_number] = spr_abbey_Sprites
		
		break;
	
		case "pink":
		//speaker_Sprite[page_number] = spr_toccata_sprites
		
		break;
		
		case "copper":
		//speaker_Sprite[page_number] = spr_toccata_sprites
	
		break;
		
		case "genesis":
		//speaker_Sprite[page_number] = spr_toccata_sprites
		
		break;
		
		case "plum":
		//speaker_Sprite[page_number] = spr_toccata_sprites
	
	
		break;
		
		case "emma":
		speaker_Sprite[page_number] = spr_emma_sprites
	
	
		break;
		
		case "radio":
		charSprite[page_number] = spr_radio_sprites
	
		break;
	
	}
	
	if argument_count >1 {
	
	
	//charSprite[page_number] = _sprite2
	charSprIndex[page_number] = _spriteIndex2
	//charSprLocation[page_number] = _speakderSide2
	
	
	//center portrait and default
		
		charSprLocation[page_number] = 683
	

		//left portrait
		if (_speakderSide2 == 2){
			charSprLocation[page_number] = 341.5
		} 
		
		//right portrait
		if (_speakderSide2 == 3){
			charSprLocation[page_number] = 1024.5
		}
		
		//1/3 portrait
		if (_speakderSide2 == 4){
			charSprLocation[page_number] = 512.25
		}
		
		//2/3 portrait
		if (_speakderSide2 == 5){
			charSprLocation[page_number] = 853.75
		}
		
	//$"Turn: {global.turn}"
//	charSprLocation[page_number]


	
	
	}
	
	show_debug_message($"Current Sprite:{charSprite[page_number]}")
	
}
*/