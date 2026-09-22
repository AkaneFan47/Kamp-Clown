/* Inherit the parent event
event_inherited();

if (goBack == true) {
   global.cam_x-= 40;
   if (global.cam_y > 0){
   global.cam_y+= 50
   }
   
   camera_set_view_pos(view_camera[0], global.cam_x, global.cam_y);
   
if (global.cam_x <= 0){
camera_set_view_pos(view_camera[0], 0, 0);

goBack = false;
global.cam_x = -1;
global.cam_y = 0
}


}
*/
