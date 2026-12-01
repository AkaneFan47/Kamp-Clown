var _w = 128
var _h = 48

var _buf = 4

draw_set_valign(fa_top)
draw_set_halign(fa_left)

var _s_col = c_green
var _fp_col = c_red
var _fe_col = #FFD464



for (var i = 0; i < frame_size; i++){
	
	
	if(!global.inv[| i+frame_pos]){
	break;
	}
	//draw frames
	draw_rectangle_colour(x,y+i*(_h+_buf),x+_w,+y+_h+i*(_h+_buf),_fe_col,_fe_col,_fe_col,_fe_col,0)
	draw_set_alpha(.5)
	//draw selected
	if i+frame_pos == selected{
	draw_rectangle_colour(x,y+i*(_h+_buf),x+_w,+y+_h+i*(_h+_buf),_s_col,_s_col,_s_col,_s_col,0)
	
	}
	draw_set_alpha(1)
	
	//draw text
	
	if i+frame_pos==selected{
		draw_text_colour(x,y+i*(_h+_buf),global.inv[| i+frame_pos],c_black,c_black,c_black,c_black,1)
	}else{
	draw_text_colour(x,y+i*(_h+_buf),global.inv[| i+frame_pos],c_black,c_black,c_black,c_black,.5)}

}


