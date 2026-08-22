acceptKey = keyboard_check_pressed(vk_space) //|| keyboard_check_pressed(ord("z"))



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
				var _txt_y = textbox_y + border;
				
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

if(draw_char < text_length[page]){

draw_char+= text_speed
draw_char = clamp(draw_char,0,text_length[page])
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
			}
			
		instance_destroy();
		}
	
	}
	//if not done typing
	else{
	draw_char = text_length[page];
	}

}
	
	




//draw the textbox
var _txtb_x = textbox_x + text_x_offset[page]
var _txtb_y = textbox_y

txtb_img += txtb_img_speed
txtb_spr_w = sprite_get_width(txtb_spr)
txtb_spr_h = sprite_get_height(txtb_spr)

//draw back of textbox
draw_sprite_ext(txtb_spr, txtb_img, _txtb_x,_txtb_y, textbox_width/txtb_spr_w,textbox_height/txtb_spr_h, 0, c_white,1)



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
	draw_sprite_ext(txtb_spr, txtb_img,_txtb_x + 48,_txtb_y - _op_space * option_number + _op_space*op, _o_w/txtb_spr_w, (_op_space - 3)/txtb_spr_h,0,c_white,1);
	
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

	//the text
	draw_text(charX[c,page], charY[c,page], char[c,page]);
}