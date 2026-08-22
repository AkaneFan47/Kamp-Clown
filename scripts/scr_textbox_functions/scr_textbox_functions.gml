function scr_set_defaults_for_text(){
	lineBreak_pos[0,page_number] = 999;
	lineBreak_num[page_number] = 0;
	lineBreak_offset[page_number] = 0;
	
	
}

/// @param string

function scr_text(_text){
	
scr_set_defaults_for_text();
text[page_number] = _text;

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




