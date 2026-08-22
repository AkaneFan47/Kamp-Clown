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
var _drawText = string_copy(text[page], 1, draw_char)
draw_text_ext(textbox_x + text_x_offset[page] + border, textbox_y + border, _drawText, line_sep,line_width )
