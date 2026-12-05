acceptKey = keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("Z"))|| keyboard_check_pressed(vk_enter) || mouse_check_button_pressed(mb_left) || keyboard_check(vk_control)



textbox_x = camera_get_view_x(view_camera[0]) + 309;
textbox_y = camera_get_view_y(view_camera[0]) + 550;


//setup
if setup == false{

	setup = true;
	draw_set_font(mcFont_bigger)
	
	draw_set_valign(fa_top)
	draw_set_halign(fa_left)
	
	//loop through pages
	
	//page_number = array_length(text[0])
	
	//how many characters are in a page
		for(var p = 0; p< page_number; p++){
		text_length[p] = string_length(text[p]);
	
		//center portrait and default
		text_x_offset[p] = 44;
		portrait_x_OffSet[p] = 683
	

		//left portrait
		if (speakerSide[p] == 2){
			portrait_x_OffSet[p] = 341.5
		} 
		
		//right portrait
		if (speakerSide[p] == 3){
			portrait_x_OffSet[p] = 1024.5
		}
		
		//1/3 portrait
		if (speakerSide[p] == 4){
			portrait_x_OffSet[p] = 512.25
		}
		
		//2/3 portrait
		if (speakerSide[p] == 5){
			portrait_x_OffSet[p] = 853.75
		}
		
		
		// get x position for textbox
		text_x_offset[p] = 44;
		
		
		
		//setting each individual character to see where to do line breaks
		for (var c = 0; c < text_length[p]; c++){
			
			var _char_pos = c +1;
			
			
			char[c,p] = string_char_at(text[p],_char_pos);
			
			//get current width of line
			var _txtUpToChar = string_copy(text[p],1,_char_pos);
			var _currentTxtW = string_width(_txtUpToChar) - string_width(char[c,p]);
			
			//get last free space
			if char[c,p] == " " {
			last_free_space = _char_pos + 1;
			}
			
			//get line breaks
			
			if (_currentTxtW - lineBreak_offset[p] > line_width){
				lineBreak_pos[lineBreak_num[p],p] = last_free_space;
				lineBreak_num[p]++;
				var _txtUptoLastSpace = string_copy(text[p],1,last_free_space);
				var _lastFreeSpaceStr = string_char_at(text[p],last_free_space);
				lineBreak_offset[p] = string_width(_txtUptoLastSpace) - string_width(_lastFreeSpaceStr);
				}
			
			
			}
		
		
			//getting each characters position
			for (var c = 0; c < text_length[p]; c++){
				var _char_pos = c + 1
				var _txt_x = textbox_x + text_x_offset[p] + border;
				var _txt_y = textbox_y + border - 20;
				
				var _txtUpToChar = string_copy(text[p],1,_char_pos);
				var _currentTxtW = string_width(_txtUpToChar) - string_width(char[c,p]);
				var _txtLine = 0;
				
				//compensate for string breaks
				for (var lb = 0; lb < lineBreak_num[p]; lb++){
					//if current looping character is after a line break
					if (_char_pos >= lineBreak_pos[lb,p]){
						var _str_copy = string_copy(text[p], lineBreak_pos[lb,p], _char_pos - lineBreak_pos[lb,p]);
						_currentTxtW = string_width(_str_copy)
						
						//record "line" this character should be on
						_txtLine = lb +1; //lb starts at 0;
					}
		 
				}
				
				//add to the x and y coordinates based on the new info
				
				charX[c,p] = _txt_x + _currentTxtW;
				charY[c,p] = _txt_y + _txtLine * line_sep
				
			}
		
		}
	
	
	}


//typing text

if (text_pauseTimer <= 0){

	if(draw_char < text_length[page]){

	draw_char+= text_speed
	draw_char = clamp(draw_char,0,text_length[page])

	var _checkChar = string_char_at(text[page], draw_char);

		if(_checkChar == "." ||_checkChar == "?" ||_checkChar == "!" ){
			text_pauseTimer = text_pause_time
			if !audio_is_playing(snd[page]){
				audio_play_sound(snd[page],8,false,1,0,1.1);
				}
		} else{
		// typing sound
		if snd_count < snd_delay{
				snd_count++;
			}else{
			snd_count=0;
			
			randomPitch= random_range(0.9,1.06)
			audio_play_sound(snd[page],8,false,1,0,randomPitch);
			}
		}

}

} else{
text_pauseTimer--;

}

//flip through pages

if acceptKey{

	//if typing done
	if draw_char == text_length[page]{
		//next page
		if page < page_number-1{
		page++;
		draw_char = 0;
		}
		//destroy itself
		else{
			//link text for options
			if option_number > 0 {
				
				create_textbox(option_link_id[option_pos]);
			}else{	
				
				if !(global.turnEvent = ""){
					global.turnEvent = "";
				}else{
					global.eventTime = false;
				}
			
			
			}


		instance_destroy();
		}
	
	}
	//if not done typing
	else{
	draw_char = text_length[page];
	}

}
	
	

draw_sprite(spr_backgrounds,sprite_index,0,0)


//draw the textbox
var _txtb_x = textbox_x + text_x_offset[page]
var _txtb_y = textbox_y

txtb_img += txtb_img_speed
txtb_spr_w = sprite_get_width(txtb_spr[page])
txtb_spr_h = sprite_get_height(txtb_spr[page])

//draw speaker
if speaker_Sprite[page] != noone{
	sprite_indexs = speaker_Sprite[page]
	var _speakerX = portrait_x_OffSet[page]
	spr_index = spr_id[page]

	
	//draw the speaker
	//draw_sprite_ext(txtb_spr[page],txtb_img,_speakerX,textbox_y,speakerSide[page],1,0,c_white,1)
	//draw_sprite_ext(sprite_index,image_index,_speakerX, textbox_y, )
	draw_sprite_ext(sprite_indexs,spr_index,_speakerX,1152, 4.4,4.4,0,c_white,1)
	
	
	if (charSprite[page] != noone){
	show_debug_message($"Current Sprite 2:{charSprite[page]}")
	spriteIndex = charSprite[page]
	var _speakerX2 = charSprLocation[page]
	sprIndex = charSprIndex[page]

	draw_sprite_ext(spriteIndex,sprIndex,_speakerX2,1152,4.4,4.4,0,c_white,1)

	}
	//draw_sprite_ext(spr_radio_sprites,0,_speakerX,1152,4.4,4.4,0,c_white,1)
	
}



	

//draw back of textbox
draw_sprite_ext(txtb_spr[page], txtb_img, _txtb_x + 100,_txtb_y, (textbox_width + 75)/txtb_spr_w,textbox_height/txtb_spr_h, 0, c_white,1)



// options

if(draw_char == text_length[page] && page == page_number - 1){
	
	//option select
	option_pos += keyboard_check_pressed(vk_down) - keyboard_check_pressed(vk_up)
	option_pos = clamp(option_pos, 0, option_number -1);
	

	//draw the options
	var _op_space = 48; //v distance between options
	var _op_bord = 18; //border
	
	//loop options
	for (var op = 0; op < option_number; op++){
	//option box
	var _o_w = string_width(option[op]) + _op_bord * 2
	draw_sprite_ext(txtb_spr[page], txtb_img,_txtb_x + 48,_txtb_y - _op_space * option_number + _op_space*op, (_o_w + 50)/txtb_spr_w, (_op_space - 3)/txtb_spr_h,0,c_white,1);
	
	// selection
	//figure out how to highlight it
	//make spr_highlight a ring like the ringmaster
	if option_pos == op{
	draw_sprite(spr_highlight,0,_txtb_x,_txtb_y - _op_space * option_number + _op_space*op)
	}
	
	
	//option text
	draw_text(_txtb_x + 48+ _op_bord, _txtb_y - _op_space * option_number + _op_space*op + 2, option[op])
	
	
	}

}



 
//draw the text

for (var c = 0; c < draw_char; c++){
	
	//special stuff
	//floating stuff
	var _floatY = 0;
	
	if (floatText[c,page] == true){
		floatDir[c,page] += -6;
		//multiply it by how much you want to float the text
		_floatY = dsin(floatDir[c,page])*4;
	}
	
	
	//shake stuff
	var _shakeX = 0;
	var _shakeY = 0;
	if (shakeText[c,page] == true){
		shakeTimer[c,page] --;
		if shakeTimer[c,page] <= 0{
			shakeTimer[c,page] = irandom_range(4, 8)
			shakeDir[c,page] = irandom(360)
		}
		_shakeX = lengthdir_x(1,shakeDir[c,page])
		_shakeY = lengthdir_y(1,shakeDir[c,page])
	}
	
	//the text
	draw_text_colour(charX[c,page] + _shakeX, charY[c,page] + _floatY + _shakeY, char[c,page],col_1[c,page] ,col_2[c,page] ,col_3[c,page] ,col_4[c,page] ,1);
}