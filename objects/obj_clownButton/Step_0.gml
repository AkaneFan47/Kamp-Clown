// Inherit the parent event
event_inherited();

if (global.cam_x < global.cam_end_x && global.cam_x != -1) {
   global.cam_x+= 40;
   audio_stop_sound(snd_gnsTalk);
   if (global.cam_y > 0){
   global.cam_y-= 50
   }
   
   camera_set_view_pos(view_camera[0], global.cam_x, global.cam_y);
}

if (global.cam_x >= global.cam_end_x){
camera_set_view_pos(view_camera[0], 1365, global.cam_y);
}