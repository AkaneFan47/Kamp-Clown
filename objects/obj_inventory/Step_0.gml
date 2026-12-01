var _kMove = keyboard_check_pressed(vk_down) - keyboard_check_pressed(vk_up)
var _itemCount = ds_list_size(global.inv)

if mouse_wheel_down(){
_kMove++
}
if mouse_wheel_up(){
_kMove--;
}

if (mouse_check_button(mb_right)){
alarm[0] = 3

}


if _kMove!=0{
	
	selected = clamp(selected+_kMove,0,_itemCount-1)
	
	//Frame Shifting
	
	
	//if selected position is greater than the frame
	if (selected > frame_pos + frame_size - 1){
		frame_pos = selected - (frame_size-1)
	}
	
	//if selected position is less than the frame
	if (selected < frame_pos){
		frame_pos = selected 
	}

}
