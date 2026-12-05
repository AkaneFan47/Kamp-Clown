
up_key = keyboard_check_pressed(vk_up) || mouse_wheel_up()
down_key = keyboard_check_pressed(vk_down)|| mouse_wheel_down()
accept_key = keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("Z"))|| keyboard_check_pressed(vk_enter) || mouse_check_button_pressed(mb_left) || keyboard_check(vk_control)

instance_destroy(obj_energyInitialize)
instance_destroy(obj_turn)


op_length = array_length(option[menu_level]); 


pos += down_key - up_key;
if pos >= op_length {pos = 0}
if pos < 0 {pos = op_length - 1}
alarm[0] = 600; 


if accept_key{
	var _sml = menu_level
		switch(menu_level){
			
		//Start, Options, Exit	
		case 0:
			switch(pos){

			case 0:
				room_goto(ClownChoose); 
				audio_stop_all()
				break;
	
			case 1: menu_level = 1;
					
				break;
	
			case 2:
			game_end();	break;

			}
		break;
		
		
		//Setting Menu
		case 1:
		switch(pos){
			
			case 0: 
			if (window_get_fullscreen()) {
			   	window_set_fullscreen(false)
			} else {
			  	window_set_fullscreen(true)
			}

		
			break;
			
			case 1: 
			if(mute){
				mute = false;
				audio_master_gain(1)
			}else{
				mute = true;
				audio_master_gain(0)
			}
		
			break;
	
			case 2:
			//Show Controls
			menu_level = 2;
			controls = true;
			
			break;
			case 3: menu_level = 0;	break;

			
		}
		case 2:
			switch(pos){
			case 0:
			controls = false;
			menu_level = 1
			break;
			}
		
	}
		
		if _sml != menu_level {pos = 0};
		op_length = array_length(option[menu_level]); 
}

